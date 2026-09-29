#!/usr/bin/env python3
"""Cria um plugin básico e o registra no marketplace."""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

sys.dont_write_bytecode = True

from sync_marketplaces import sync


ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry.json"
NAME_PATTERN = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")


def write_json(path: Path, data: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description="Cria e registra um plugin básico.")
    parser.add_argument("name", help="Slug em kebab-case")
    parser.add_argument("display_name", help="Nome de exibição")
    parser.add_argument("description", help="Descrição curta e completa")
    args = parser.parse_args()

    if not NAME_PATTERN.fullmatch(args.name):
        parser.error("name deve estar em kebab-case")

    plugin_dir = ROOT / "plugins" / args.name
    if plugin_dir.exists():
        parser.error(f"plugins/{args.name} já existe")

    registry = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    if any(plugin["name"] == args.name for plugin in registry["plugins"]):
        parser.error(f"{args.name} já está registrado")

    author = registry["owner"]
    version = "0.1.0"
    homepage = f"{registry['repository']}/tree/main/plugins/{args.name}"
    source = f"./plugins/{args.name}"

    skill_dir = plugin_dir / "skills" / args.name
    skill_dir.mkdir(parents=True)
    (skill_dir / "SKILL.md").write_text(
        "---\n"
        f"name: {args.name}\n"
        "description: >-\n"
        f"  {args.description}\n"
        "---\n\n"
        f"# {args.display_name}\n\n"
        f"{args.description}\n\n"
        "## Instruções\n\n"
        "1. Confirme o objetivo e o escopo antes de agir.\n"
        "2. Reúna evidências relevantes para a tarefa.\n"
        "3. Execute somente as ações solicitadas.\n"
        "4. Valide o resultado e relate limitações.\n",
        encoding="utf-8",
    )

    base_manifest = {
        "name": args.name,
        "description": args.description,
        "version": version,
        "author": author,
    }
    write_json(plugin_dir / "plugin.json", base_manifest)

    codex_manifest = {
        **base_manifest,
        "homepage": homepage,
        "repository": registry["repository"],
        "keywords": [args.name],
        "skills": "./skills/",
        "interface": {
            "displayName": args.display_name,
            "shortDescription": args.description[:80],
            "longDescription": args.description,
            "developerName": author["name"],
            "category": "Developer Tools",
            "capabilities": ["Interactive"],
            "websiteURL": registry["repository"],
            "defaultPrompt": f"Use {args.display_name} nesta tarefa.",
        },
    }
    write_json(plugin_dir / ".codex-plugin/plugin.json", codex_manifest)

    claude_manifest = {
        **base_manifest,
        "homepage": homepage,
        "repository": registry["repository"],
        "keywords": [args.name],
        "skills": "./skills/",
    }
    write_json(plugin_dir / ".claude-plugin/plugin.json", claude_manifest)

    bithub_manifest = {
        "name": args.name,
        "displayName": args.display_name,
        "description": args.description,
        "version": version,
        "repository": registry["repository"],
        "homepage": homepage,
        "keywords": [args.name],
        "skills": "./skills",
    }
    write_json(plugin_dir / ".bithub-plugin/plugin.json", bithub_manifest)

    cursor_manifest = {
        **bithub_manifest,
        "author": {"name": author["name"]},
        "category": "developer-tools",
        "tags": [args.name],
        "skills": "./skills/",
    }
    write_json(plugin_dir / ".cursor-plugin/plugin.json", cursor_manifest)

    registry["plugins"].append(
        {
            "name": args.name,
            "displayName": args.display_name,
            "description": args.description,
            "version": version,
            "category": "developer-tools",
            "keywords": [args.name],
            "dir": args.name,
            "source": source,
            "homepage": homepage,
            "repository": registry["repository"],
            "author": author,
        }
    )
    write_json(REGISTRY_PATH, registry)
    sync()
    print(f"Plugin criado em plugins/{args.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
