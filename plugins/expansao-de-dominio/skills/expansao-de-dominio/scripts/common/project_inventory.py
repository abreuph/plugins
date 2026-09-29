#!/usr/bin/env python3
"""Generate a Markdown inventory for a project directory."""

from __future__ import annotations

import argparse
import os
from collections import Counter
from pathlib import Path


IGNORE_DIRS = {
    ".git",
    ".next",
    ".turbo",
    ".venv",
    "venv",
    "env",
    "node_modules",
    "dist",
    "build",
    "coverage",
    ".cache",
    ".pytest_cache",
    "__pycache__",
    "target",
    "vendor",
}

SAFE_ENV_FILES = {".env.example", ".env.sample", ".env.template"}

HIGH_SIGNAL_NAMES = {
    "README",
    "AGENTS",
    "CHANGELOG",
    "CONTRIBUTING",
    "LICENSE",
    "Dockerfile",
    "docker-compose",
    "package.json",
    "pnpm-lock.yaml",
    "yarn.lock",
    "package-lock.json",
    "pyproject.toml",
    "requirements.txt",
    "poetry.lock",
    "Pipfile",
    "go.mod",
    "Cargo.toml",
    "pom.xml",
    "build.gradle",
    "settings.gradle",
    "composer.json",
    "Gemfile",
    "Makefile",
    ".env.example",
    ".env.sample",
    "next.config",
    "vite.config",
    "tailwind.config",
    "tsconfig.json",
    "eslint.config",
    "wrangler",
}


def should_ignore(path: Path) -> bool:
    if any(part in IGNORE_DIRS for part in path.parts):
        return True
    name = path.name
    return name.startswith(".env") and name not in SAFE_ENV_FILES


def is_safe_env_example(path: Path) -> bool:
    return path.name in SAFE_ENV_FILES


def rel(path: Path, root: Path) -> str:
    return path.relative_to(root).as_posix()


def is_high_signal(path: Path) -> bool:
    name = path.name
    stem = path.stem
    return is_safe_env_example(path) or any(
        name == item or name.startswith(f"{item}.") or stem == item for item in HIGH_SIGNAL_NAMES
    )


def collect(root: Path) -> tuple[list[Path], list[Path]]:
    files: list[Path] = []
    dirs: list[Path] = []
    for current, dirnames, filenames in os.walk(root):
        current_path = Path(current)
        dirnames[:] = sorted(d for d in dirnames if d not in IGNORE_DIRS)
        dirs.extend(current_path / d for d in dirnames)
        for filename in sorted(filenames):
            path = current_path / filename
            if not should_ignore(path.relative_to(root)):
                files.append(path)
    return files, dirs


def top_level_tree(root: Path, max_depth: int) -> list[str]:
    lines: list[str] = []
    for path in sorted(root.rglob("*")):
        relative = path.relative_to(root)
        if should_ignore(relative) or len(relative.parts) > max_depth:
            continue
        indent = "  " * (len(relative.parts) - 1)
        suffix = "/" if path.is_dir() else ""
        lines.append(f"{indent}- {relative.name}{suffix}")
    return lines


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate a Markdown inventory for a project directory.")
    parser.add_argument("root", nargs="?", default=".", help="Project root to inspect.")
    parser.add_argument("--tree-depth", type=int, default=3, help="Maximum depth for the compact tree.")
    parser.add_argument("--top", type=int, default=40, help="Maximum rows in high-signal lists.")
    args = parser.parse_args()

    root = Path(args.root).expanduser().resolve()
    if not root.exists() or not root.is_dir():
        raise SystemExit(f"Project root is not a directory: {root}")

    files, dirs = collect(root)
    ext_counts = Counter(path.suffix.lower() or "[no extension]" for path in files)
    top_dirs = Counter(path.relative_to(root).parts[0] for path in files if path.relative_to(root).parts)
    high_signal = [path for path in files if is_high_signal(path)]

    print(f"# Project Inventory: `{root}`")
    print()
    print("## Summary")
    print()
    print(f"- Files scanned: {len(files)}")
    print(f"- Directories scanned: {len(dirs)}")
    print()
    print("## Top-Level File Distribution")
    print()
    for name, count in top_dirs.most_common(args.top):
        print(f"- `{name}`: {count}")
    print()
    print("## Extensions")
    print()
    for ext, count in ext_counts.most_common(args.top):
        print(f"- `{ext}`: {count}")
    print()
    print("## High-Signal Files")
    print()
    for path in sorted(high_signal)[: args.top]:
        print(f"- `{rel(path, root)}`")
    print()
    print("## Compact Tree")
    print()
    for line in top_level_tree(root, args.tree_depth)[: args.top * 4]:
        print(line)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
