#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Uso:
  collect-system-docker-audit.sh --local [--window 24h] [--samples 3]
  collect-system-docker-audit.sh --target usuario@host [--window 24h] [--samples 3]

Coleta informações somente leitura de macOS e Docker.
Não reinicia, instala, remove, limpa ou altera o alvo.
EOF
}

mode=""; target=""; window="24h"; samples="3"
while (($#)); do
  case "$1" in
    --local) mode="local"; shift ;;
    --target) [[ $# -ge 2 ]] || { echo "Falta valor para --target" >&2; exit 2; }; mode="ssh"; target="$2"; shift 2 ;;
    --window) [[ $# -ge 2 ]] || { echo "Falta valor para --window" >&2; exit 2; }; window="$2"; shift 2 ;;
    --samples) [[ $# -ge 2 ]] || { echo "Falta valor para --samples" >&2; exit 2; }; samples="$2"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Argumento desconhecido: $1" >&2; usage >&2; exit 2 ;;
  esac
done

[[ "$mode" == "local" || "$mode" == "ssh" ]] || { echo "Informe --local ou --target" >&2; exit 2; }
[[ "$window" =~ ^[0-9]+[smhdw]$ ]] || { echo "Janela inválida: $window" >&2; exit 2; }
[[ "$samples" =~ ^[1-9][0-9]?$ ]] || { echo "Amostras inválidas: $samples" >&2; exit 2; }

run_collector() {
  if [[ "$mode" == "local" ]]; then
    bash -s -- "$window" "$samples"
  else
    [[ -n "$target" && ! "$target" =~ ^- && "$target" =~ ^[A-Za-z0-9._@:-]+$ ]] || { echo "Alvo SSH inválido" >&2; exit 2; }
    ssh -o BatchMode=yes -o ConnectTimeout=15 "$target" bash -s -- "$window" "$samples"
  fi
}

run_collector <<'REMOTE'
set -u
window="$1"; samples="$2"
section(){ printf '\n===== %s =====\n' "$1"; }

section "IDENTIFICATION"
hostname 2>/dev/null || true
date 2>/dev/null || true
sw_vers 2>/dev/null || true
uname -a 2>/dev/null || true

section "CPU_AND_LOAD"
sysctl -n machdep.cpu.brand_string 2>/dev/null || true
sysctl -n hw.logicalcpu 2>/dev/null || true
sysctl -n hw.physicalcpu 2>/dev/null || true
uptime 2>/dev/null || true

section "MEMORY"
sysctl -n hw.memsize 2>/dev/null | awk '{printf "physical_bytes=%s\n",$1}' || true
vm_stat 2>/dev/null || true
memory_pressure 2>/dev/null | sed -n '1,20p' || true

section "FILESYSTEM"
df -h 2>/dev/null || true
df -i 2>/dev/null || true

section "TOP_CPU"
ps -Ao pid,comm,%cpu,%mem,etime -r 2>/dev/null | head -20 || true

section "TOP_MEMORY"
ps -Ao pid,comm,%cpu,%mem,rss,etime -m 2>/dev/null | head -20 || true

section "NETWORK"
netstat -ib 2>/dev/null | head -40 || true
scutil --dns 2>/dev/null | sed -n '1,80p' || true

section "POWER_THERMAL"
pmset -g batt 2>/dev/null || true
pmset -g therm 2>/dev/null || true

if ! command -v docker >/dev/null 2>&1; then
  section "DOCKER"; echo "docker não encontrado"; exit 0
fi
if ! docker info >/dev/null 2>&1; then
  section "DOCKER"; echo "docker presente, mas daemon/engine indisponível"; exit 0
fi

section "DOCKER_VERSION"
docker version 2>&1 || true
section "DOCKER_INFO"
docker info 2>&1 | grep -E 'Containers:|Running:|Paused:|Stopped:|Server Version:|Storage Driver:|Logging Driver:|CPUs:|Total Memory:|Name:' || true
section "DOCKER_DISK"
docker system df 2>&1 || true
section "CONTAINERS"
docker ps -a --format '{{.Names}}|{{.Status}}|{{.Image}}|{{.Ports}}' || true
section "CONTAINER_STATE"
for id in $(docker ps -aq); do
  docker inspect --format '{{.Name}}|status={{.State.Status}}|restarts={{.RestartCount}}|oom={{.State.OOMKilled}}|exit={{.State.ExitCode}}|started={{.State.StartedAt}}' "$id" 2>/dev/null || true
done
section "CONTAINER_POLICIES"
for id in $(docker ps -aq); do
  docker inspect --format '{{.Name}}|restart={{.HostConfig.RestartPolicy.Name}}|memory={{.HostConfig.Memory}}|nanoCpus={{.HostConfig.NanoCpus}}|log={{.HostConfig.LogConfig.Type}}|mounts={{len .Mounts}}' "$id" 2>/dev/null || true
done
section "DOCKER_STATS"
i=1
while [ "$i" -le "$samples" ]; do
  date +%H:%M:%S 2>/dev/null || true
  docker stats --no-stream --format '{{.Name}}|cpu={{.CPUPerc}}|mem={{.MemUsage}}|mempct={{.MemPerc}}|net={{.NetIO}}|block={{.BlockIO}}|pids={{.PIDs}}' 2>&1 || true
  i=$((i+1)); [ "$i" -le "$samples" ] && sleep 2
done
section "LOG_SUMMARY"
for name in $(docker ps --format '{{.Names}}'); do
  tmp=$(mktemp)
  docker logs --since "$window" --tail 100000 --timestamps "$name" >"$tmp" 2>&1 || true
  lines=$(wc -l <"$tmp" | tr -d ' ')
  errors=$(grep -Eic ' ERROR |ERROR:|\[error\]|FATAL|PANIC|OutOfMemory|OOM' "$tmp" || true)
  warns=$(grep -Eic ' WARN |WARNING:|\[warn\]' "$tmp" || true)
  printf '%s|lines=%s|errors=%s|warns=%s\n' "$name" "$lines" "$errors" "$warns"
  rm -f "$tmp"
done
REMOTE
