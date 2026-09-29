param(
    [ValidatePattern('^[0-9]+[smhdw]$')]
    [string]$Window = '24h',

    [ValidateRange(1, 99)]
    [int]$Samples = 3
)

$ErrorActionPreference = 'Continue'

function Section([string]$Name) {
    Write-Output "`n===== $Name ====="
}

function Safe([scriptblock]$Action) {
    try { & $Action } catch { Write-Output "unavailable: $($_.Exception.Message)" }
}

Section 'IDENTIFICATION'
Safe { hostname }
Safe { Get-Date -Format o }
Safe { Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, OsBuildNumber, OsArchitecture, CsName | Format-List }

Section 'CPU_AND_LOAD'
Safe { Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors, MaxClockSpeed, LoadPercentage | Format-List }

Section 'MEMORY'
Safe {
    $os = Get-CimInstance Win32_OperatingSystem
    [pscustomobject]@{
        TotalVisibleMemoryMB = [math]::Round($os.TotalVisibleMemorySize / 1KB, 2)
        FreePhysicalMemoryMB = [math]::Round($os.FreePhysicalMemory / 1KB, 2)
        TotalVirtualMemoryMB = [math]::Round($os.TotalVirtualMemorySize / 1KB, 2)
        FreeVirtualMemoryMB = [math]::Round($os.FreeVirtualMemory / 1KB, 2)
    } | Format-List
}

Section 'FILESYSTEM'
Safe { Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | Select-Object DeviceID, VolumeName, FileSystem, @{N='SizeGB';E={[math]::Round($_.Size/1GB,2)}}, @{N='FreeGB';E={[math]::Round($_.FreeSpace/1GB,2)}} | Format-Table -AutoSize }

Section 'TOP_CPU'
Safe { Get-Process | Sort-Object CPU -Descending | Select-Object -First 20 Id, ProcessName, CPU, WorkingSet64 | Format-Table -AutoSize }

Section 'TOP_MEMORY'
Safe { Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 20 Id, ProcessName, @{N='WorkingSetMB';E={[math]::Round($_.WorkingSet64/1MB,2)}}, CPU | Format-Table -AutoSize }

Section 'SERVICES_NOT_RUNNING'
Safe { Get-Service | Where-Object { $_.StartType -eq 'Automatic' -and $_.Status -ne 'Running' } | Select-Object Name, DisplayName, Status, StartType | Format-Table -AutoSize }

Section 'NETWORK'
Safe { Get-NetAdapter | Select-Object Name, InterfaceDescription, Status, LinkSpeed, MacAddress | Format-Table -AutoSize }
Safe { Get-NetIPConfiguration | Select-Object InterfaceAlias, IPv4Address, IPv4DefaultGateway, DNSServer | Format-List }

$docker = Get-Command docker -ErrorAction SilentlyContinue
if (-not $docker) {
    Section 'DOCKER'
    Write-Output 'docker não encontrado'
    exit 0
}

$dockerReady = $true
try { docker info *> $null; if ($LASTEXITCODE -ne 0) { $dockerReady = $false } } catch { $dockerReady = $false }
if (-not $dockerReady) {
    Section 'DOCKER'
    Write-Output 'docker presente, mas daemon/engine indisponível'
    exit 0
}

Section 'DOCKER_VERSION'
Safe { docker version }
Section 'DOCKER_INFO'
Safe { docker info }
Section 'DOCKER_DISK'
Safe { docker system df }
Section 'CONTAINERS'
Safe { docker ps -a --format '{{.Names}}|{{.Status}}|{{.Image}}|{{.Ports}}' }
Section 'CONTAINER_STATE'
Safe {
    $ids = @(docker ps -aq)
    foreach ($id in $ids) {
        docker inspect --format '{{.Name}}|status={{.State.Status}}|restarts={{.RestartCount}}|oom={{.State.OOMKilled}}|exit={{.State.ExitCode}}|started={{.State.StartedAt}}' $id
    }
}
Section 'CONTAINER_POLICIES'
Safe {
    $ids = @(docker ps -aq)
    foreach ($id in $ids) {
        docker inspect --format '{{.Name}}|restart={{.HostConfig.RestartPolicy.Name}}|memory={{.HostConfig.Memory}}|nanoCpus={{.HostConfig.NanoCpus}}|log={{.HostConfig.LogConfig.Type}}|mounts={{len .Mounts}}' $id
    }
}
Section 'DOCKER_STATS'
for ($i = 1; $i -le $Samples; $i++) {
    Write-Output (Get-Date -Format HH:mm:ss)
    Safe { docker stats --no-stream --format '{{.Name}}|cpu={{.CPUPerc}}|mem={{.MemUsage}}|mempct={{.MemPerc}}|net={{.NetIO}}|block={{.BlockIO}}|pids={{.PIDs}}' }
    if ($i -lt $Samples) { Start-Sleep -Seconds 2 }
}

Section 'LOG_SUMMARY'
Safe {
    $names = @(docker ps --format '{{.Names}}')
    foreach ($name in $names) {
        $lines = @(docker logs --since $Window --tail 100000 --timestamps $name 2>&1)
        $errors = ($lines | Select-String -Pattern ' ERROR |ERROR:|\[error\]|FATAL|PANIC|OutOfMemory|OOM' -AllMatches).Count
        $warns = ($lines | Select-String -Pattern ' WARN |WARNING:|\[warn\]' -AllMatches).Count
        Write-Output "$name|lines=$($lines.Count)|errors=$errors|warns=$warns"
    }
}
