#!/usr/bin/env python3
"""Gera os manifestos de marketplace a partir de registry.json."""

from __future__ import annotations

import json
from pathlib import Path


ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry.json"


def write_json(path: Path, data: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def common_header(registry: dict) -> dict:
    return {
        "name": registry["name"],
        "description": registry["description"],
        "owner": registry["owner"],
        "metadata": {
            "description": registry["description"],
            "version": registry["version"],
            "pluginRoot": "plugins",
        },
    }


def portable_plugins(registry: dict) -> list[dict]:
    fields = (
        "name",
        "displayName",
        "description",
        "version",
        "category",
        "keywords",
        "dir",
        "source",
        "homepage",
        "repository",
    )
    return [{key: plugin[key] for key in fields} for plugin in registry["plugins"]]


def sync() -> None:
    registry = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    portable = portable_plugins(registry)

    antigravity = {**common_header(registry), "plugins": portable}
    write_json(ROOT / ".antigravity/marketplace.json", antigravity)
    write_json(ROOT / ".gemini-plugin/marketplace.json", antigravity)

    bithub_plugins = []
    for plugin in portable:
        item = {key: value for key, value in plugin.items() if key != "dir"}
        bithub_plugins.append(item)
    bithub = {
        **common_header(registry),
        "displayName": registry["displayName"],
        "plugins": bithub_plugins,
    }
    write_json(ROOT / ".bithub-plugin/marketplace.json", bithub)

    claude_plugins = []
    for plugin in registry["plugins"]:
        claude_plugins.append(
            {
                "name": plugin["name"],
                "source": plugin["source"],
                "description": plugin["description"],
                "version": plugin["version"],
                "author": plugin["author"],
                "category": plugin["category"],
                "homepage": plugin["homepage"],
                "keywords": plugin["keywords"],
            }
        )
    claude = {
        "$schema": "https://anthropic.com/claude-code/marketplace.schema.json",
        **common_header(registry),
        "plugins": claude_plugins,
    }
    write_json(ROOT / ".claude-plugin/marketplace.json", claude)

    cursor = {
        "name": registry["name"],
        "description": registry["description"],
        "plugins": [
            {
                "name": plugin["name"],
                "source": plugin["source"],
                "description": plugin["description"],
            }
            for plugin in registry["plugins"]
        ],
    }
    write_json(ROOT / ".cursor-plugin/marketplace.json", cursor)

    codex = {
        "name": "personal",
        "interface": {"displayName": registry["displayName"]},
        "plugins": [
            {
                "name": plugin["name"],
                "source": {"source": "local", "path": plugin["source"]},
                "policy": {
                    "installation": "AVAILABLE",
                    "authentication": "ON_INSTALL",
                },
                "category": "Productivity",
            }
            for plugin in registry["plugins"]
        ],
    }
    write_json(ROOT / ".agents/plugins/marketplace.json", codex)


if __name__ == "__main__":
    sync()
    print("Manifestos sincronizados com registry.json.")
