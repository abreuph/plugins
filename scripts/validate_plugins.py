#!/usr/bin/env python3
"""Valida a estrutura, os JSONs e os arquivos essenciais do marketplace."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parent.parent
NAME_PATTERN = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
SEMVER_PATTERN = re.compile(r"^\d+\.\d+\.\d+$")
FORBIDDEN_NAMES = {".env", "node_modules", "__pycache__"}
CATALOG_ICON_MAX_BYTES = 1_000_000


def load_json(path: Path, errors: list[str]) -> dict:
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        errors.append(f"JSON inválido em {path.relative_to(ROOT)}: {exc}")
        return {}


def main() -> int:
    errors: list[str] = []
    registry = load_json(ROOT / "registry.json", errors)
    plugins = registry.get("plugins", [])

    expected_marketplaces = (
        ".agents/plugins/marketplace.json",
        ".antigravity/marketplace.json",
        ".bithub-plugin/marketplace.json",
        ".claude-plugin/marketplace.json",
        ".cursor-plugin/marketplace.json",
        ".gemini-plugin/marketplace.json",
    )
    for relative in expected_marketplaces:
        path = ROOT / relative
        if not path.is_file():
            errors.append(f"Manifesto ausente: {relative}")
        else:
            load_json(path, errors)

    registered_names = set()
    for entry in plugins:
        name = entry.get("name", "")
        registered_names.add(name)
        if not NAME_PATTERN.fullmatch(name):
            errors.append(f"Nome de plugin inválido: {name!r}")
        if not SEMVER_PATTERN.fullmatch(entry.get("version", "")):
            errors.append(f"Versão inválida para {name}: {entry.get('version')!r}")

        plugin_dir = ROOT / "plugins" / name
        if not plugin_dir.is_dir():
            errors.append(f"Diretório ausente: plugins/{name}")
            continue

        for relative in ("plugin.json", ".codex-plugin/plugin.json"):
            manifest_path = plugin_dir / relative
            if not manifest_path.is_file():
                errors.append(f"Manifesto ausente: plugins/{name}/{relative}")
                continue
            manifest = load_json(manifest_path, errors)
            if manifest.get("name") != name:
                errors.append(f"Nome divergente em plugins/{name}/{relative}")
            if not SEMVER_PATTERN.fullmatch(manifest.get("version", "")):
                errors.append(f"Versão inválida em plugins/{name}/{relative}")
            icon = manifest.get("icon")
            if isinstance(icon, str):
                icon_path = (plugin_dir / icon).resolve()
                if not icon_path.is_relative_to(plugin_dir.resolve()) or not icon_path.is_file():
                    errors.append(f"Ícone ausente ou fora do plugin em plugins/{name}/{relative}")
                elif icon_path.stat().st_size >= CATALOG_ICON_MAX_BYTES:
                    errors.append(
                        f"Ícone acima de 1 MB em plugins/{name}/{relative}: "
                        f"{icon_path.relative_to(plugin_dir)}"
                    )

        skill_files = list((plugin_dir / "skills").glob("*/SKILL.md"))
        if not skill_files:
            errors.append(f"Nenhuma skill encontrada em plugins/{name}/skills")
        for skill_file in skill_files:
            content = skill_file.read_text(encoding="utf-8")
            if not content.startswith("---\n") or "\nname:" not in content[:500]:
                errors.append(f"Frontmatter inválido em {skill_file.relative_to(ROOT)}")

    disk_names = {path.name for path in (ROOT / "plugins").iterdir() if path.is_dir()}
    for name in sorted(disk_names - registered_names):
        errors.append(f"Plugin não registrado: plugins/{name}")

    for path in ROOT.rglob("*"):
        if path.name == ".git" and path != ROOT / ".git":
            errors.append(f"Repositório Git aninhado: {path.relative_to(ROOT)}")
        if path.name in FORBIDDEN_NAMES:
            errors.append(f"Artefato proibido: {path.relative_to(ROOT)}")
        if path.is_file() and path.suffix.lower() in {".pem", ".p12", ".key"}:
            errors.append(f"Possível segredo: {path.relative_to(ROOT)}")

    if errors:
        print("Falha na validação:")
        for error in errors:
            print(f"- {error}")
        return 1

    print(f"Marketplace válido: {len(plugins)} plugins registrados.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
