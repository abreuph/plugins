#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Uso:
  collect-linux-docker-audit.sh --target usuario@host [--window 24h] [--samples 3]
  collect-linux-docker-audit.sh --local [--window 24h] [--samples 3]

Coleta informações somente leitura de Linux e Docker e imprime em stdout.
Não reinicia, limpa, instala ou altera o alvo.
EOF
}

target=""
mode=""
window="24h"
samples="3"

while (($#)); do
  case "$1" in
    --target)
      [[ $# -ge 2 ]] || { echo "Falta valor para --target" >&2; exit 2; }
      target="$2"
      mode="ssh"
      shift 2
      ;;
    --local)
      mode="local"
      shift
      ;;
    --window)
      [[ $# -ge 2 ]] || { echo "Falta valor para --window" >&2; exit 2; }
      window="$2"
      shift 2
      ;;
    --samples)
      [[ $# -ge 2 ]] || { echo "Falta valor para --samples" >&2; exit 2; }
      samples="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Argumento desconhecido: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

[[ "$mode" == "local" || "$mode" == "ssh" ]] || {
  echo "Informe --target ou --local" >&2
  exit 2
}

[[ "$window" =~ ^[0-9]+[smhdw]$ ]] || {
  echo "Janela inválida: $window (exemplo: 30m, 24h, 7d)" >&2
  exit 2
}

[[ "$samples" =~ ^[1-9][0-9]?$ ]] || {
  echo "Amostras inválidas: $samples (1 a 99)" >&2
  exit 2
}

if [[ "$mode" == "ssh" ]]; then
  [[ -n "$target" && ! "$target" =~ ^- && "$target" =~ ^[A-Za-z0-9._@:-]+$ ]] || {
    echo "Alvo SSH inválido" >&2
    exit 2
  }
fi

run_collector() {
  if [[ "$mode" == "local" ]]; then
    bash -s -- "$window" "$samples"
  else
    ssh -o BatchMode=yes -o ConnectTimeout=15 "$target" bash -s -- "$window" "$samples"
  fi
}

run_collector <<'REMOTE'
set -u
window="$1"
samples="$2"

section() {
  printf '\n===== %s =====\n' "$1"
}

section "IDENTIFICATION"
hostname 2>/dev/null || true
date 2>/dev/null || true
uname -a 2>/dev/null || true
sed -n '1,16p' /etc/os-release 2>/dev/null || true

section "CPU_AND_LOAD"
command -v nproc >/dev/null && nproc || true
command -v lscpu >/dev/null && lscpu | grep -E 'Model name|Socket|Core|Thread|CPU MHz|Virtualization|Hypervisor' || true
uptime 2>/dev/null || true

section "MEMORY"
free -h 2>/dev/null || true
sysctl vm.swappiness vm.overcommit_memory vm.overcommit_ratio \
  vm.dirty_background_ratio vm.dirty_ratio 2>/dev/null || true

section "FILESYSTEM"
df -hT 2>/dev/null || true
df -ih 2>/dev/null || true

section "VMSTAT"
command -v vmstat >/dev/null && vmstat 1 5 || true

section "TOP_CPU"
ps -eo pid,comm,%cpu,%mem,etime --sort=-%cpu 2>/dev/null | head -20 || true

section "TOP_MEMORY"
ps -eo pid,comm,%cpu,%mem,rss,etime --sort=-rss 2>/dev/null | head -20 || true

section "SYSTEMD_FAILURES"
systemctl --failed --no-pager 2>/dev/null || true

if ! command -v docker >/dev/null; then
  section "DOCKER"
  echo "docker não encontrado"
  exit 0
fi

if ! docker info >/dev/null 2>&1; then
  section "DOCKER"
  echo "docker presente, mas sem acesso ao daemon"
  exit 0
fi

section "DOCKER_VERSION"
docker version 2>&1 || true

section "DOCKER_INFO"
docker info 2>&1 | grep -E \
  'Containers:|Running:|Paused:|Stopped:|Server Version:|Storage Driver:|Backing Filesystem:|Logging Driver:|Cgroup Driver:|Cgroup Version:|Docker Root Dir:|CPUs:|Total Memory:|Name:' || true

section "DOCKER_DISK"
docker system df 2>&1 || true

section "CONTAINERS"
docker ps -a --format '{{.Names}}|{{.Status}}|{{.Image}}|{{.Ports}}' || true

section "CONTAINER_STATE"
for id in $(docker ps -aq); do
  docker inspect --format \
    '{{.Name}}|status={{.State.Status}}|restarts={{.RestartCount}}|oom={{.State.OOMKilled}}|exit={{.State.ExitCode}}|started={{.State.StartedAt}}' \
    "$id" 2>/dev/null || true
done

section "CONTAINER_POLICIES"
for id in $(docker ps -aq); do
  docker inspect --format \
    '{{.Name}}|restart={{.HostConfig.RestartPolicy.Name}}|memory={{.HostConfig.Memory}}|nanoCpus={{.HostConfig.NanoCpus}}|cpuShares={{.HostConfig.CpuShares}}|log={{.HostConfig.LogConfig.Type}}|logopts={{json .HostConfig.LogConfig.Config}}|mounts={{len .Mounts}}' \
    "$id" 2>/dev/null || true
done

section "HEALTHCHECKS"
for id in $(docker ps -aq); do
  name=$(docker inspect --format '{{.Name}}' "$id" 2>/dev/null || echo "$id")
  if docker inspect "$id" 2>/dev/null | grep -q '"Healthcheck"'; then
    printf '%s|defined\n' "$name"
  else
    printf '%s|none\n' "$name"
  fi
done

section "NETWORKS"
docker network ls 2>&1 || true

section "MOUNTS_AND_IPS"
for id in $(docker ps -q); do
  docker inspect --format \
    '{{.Name}}|ip={{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}|mounts={{range .Mounts}}{{.Source}}->{{.Destination}};{{end}}' \
    "$id" 2>/dev/null || true
done

section "DOCKER_STATS"
i=1
while [ "$i" -le "$samples" ]; do
  date +%H:%M:%S 2>/dev/null || true
  docker stats --no-stream --format \
    '{{.Name}}|cpu={{.CPUPerc}}|mem={{.MemUsage}}|mempct={{.MemPerc}}|net={{.NetIO}}|block={{.BlockIO}}|pids={{.PIDs}}' \
    2>&1 || true
  i=$((i + 1))
  [ "$i" -le "$samples" ] && sleep 2
done

section "LOG_SUMMARY"
for name in $(docker ps --format '{{.Names}}'); do
  tmp=$(mktemp)
  timeout 25s docker logs --since "$window" --tail 250000 --timestamps "$name" >"$tmp" 2>&1 || true
  lines=$(wc -l <"$tmp")
  errors=$(grep -Ec ' ERROR |^.*ERROR:|\[error\]|FATAL|PANIC|OutOfMemory|OOM' "$tmp" || true)
  warns=$(grep -Ec ' WARN |^.*WARNING:|\[warn\]' "$tmp" || true)
  printf '%s|lines=%s|errors=%s|warns=%s\n' "$name" "$lines" "$errors" "$warns"
  rm -f "$tmp"
done

if docker inspect nginx >/dev/null 2>&1; then
  section "NGINX_HTTP"
  tmp=$(mktemp)
  timeout 25s docker logs --since "$window" --tail 300000 nginx >"$tmp" 2>&1 || true
  awk '$9 ~ /^[1-5][0-9][0-9]$/ {a[$9]++; total++}
       END {for (s in a) print s "|" a[s]; print "responses|" total+0}' "$tmp" | sort
  awk '$9 ~ /^5[0-9][0-9]$/ {n++} END {print "http_5xx|" n+0}' "$tmp"
  failures=$(grep -Ec 'connect\(\) failed|upstream timed out|no live upstreams' "$tmp" || true)
  printf 'upstream_failures|%s\n' "$failures"
  rm -f "$tmp"
fi

section "BACKUP_RELATED_PROCESSES"
ps auxww 2>/dev/null | grep -Ei 'backup|pg_dump|mysqldump|rsync|rclone|restic|borg|dropbox' | grep -v grep || true
REMOTE
