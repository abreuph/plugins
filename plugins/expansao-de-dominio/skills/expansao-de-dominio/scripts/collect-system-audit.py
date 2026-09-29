#!/usr/bin/env python3
"""Cross-platform launcher for read-only system + Docker audit collectors."""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parent


def parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        description="Detecta o sistema operacional e executa o coletor de auditoria somente leitura adequado."
    )
    p.add_argument("--window", default="24h", help="Janela de logs Docker. Ex.: 30m, 24h, 7d")
    p.add_argument("--samples", type=int, default=3, help="Quantidade de amostras de métricas (1-99)")
    p.add_argument("--target", help="Alvo SSH para coletores Unix, ex.: usuario@host")
    p.add_argument("--platform", choices=["linux", "macos", "windows"], help="Override de plataforma")
    return p


def detect_platform(override: str | None) -> str:
    if override:
        return override
    value = platform.system().lower()
    if value == "linux":
        return "linux"
    if value == "darwin":
        return "macos"
    if value == "windows":
        return "windows"
    raise SystemExit(f"Sistema operacional não suportado: {platform.system()}")


def command_for(kind: str, window: str, samples: int, target: str | None) -> list[str]:
    if not 1 <= samples <= 99:
        raise SystemExit("--samples deve estar entre 1 e 99")

    if kind == "linux":
        script = ROOT / "linux" / "collect-system-docker-audit.sh"
        cmd = ["bash", str(script), "--window", window, "--samples", str(samples)]
        cmd += ["--target", target] if target else ["--local"]
        return cmd

    if kind == "macos":
        script = ROOT / "macos" / "collect-system-docker-audit.sh"
        cmd = ["bash", str(script), "--window", window, "--samples", str(samples)]
        cmd += ["--target", target] if target else ["--local"]
        return cmd

    if target:
        raise SystemExit("--target SSH não é suportado pelo coletor Windows. Execute localmente no Windows ou use o coletor do SO remoto.")

    script = ROOT / "windows" / "collect-system-docker-audit.ps1"
    shell = shutil.which("pwsh") or shutil.which("powershell")
    if not shell:
        raise SystemExit("PowerShell/pwsh não encontrado no PATH.")
    return [shell, "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", str(script), "-Window", window, "-Samples", str(samples)]


def main() -> int:
    args = parser().parse_args()
    kind = detect_platform(args.platform)
    cmd = command_for(kind, args.window, args.samples, args.target)
    collector = (ROOT / kind / ('collect-system-docker-audit.ps1' if kind == 'windows' else 'collect-system-docker-audit.sh')).name
    print(f"[expansao-de-dominio] plataforma={kind} coletor={collector}", file=sys.stderr)
    try:
        return subprocess.run(cmd, check=False).returncode
    except FileNotFoundError as exc:
        raise SystemExit(f"Dependência necessária não encontrada: {exc.filename}") from exc


if __name__ == "__main__":
    raise SystemExit(main())
