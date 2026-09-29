#!/usr/bin/env python3
"""Classify SQL conservatively without executing it."""

from __future__ import annotations

import argparse
import json
import re
import sys


MUTABLE = {
    "insert", "update", "delete", "merge", "replace", "upsert", "truncate",
    "create", "alter", "drop", "rename", "comment", "grant", "revoke",
    "call", "execute", "exec", "copy", "load", "import", "restore", "backup",
    "vacuum", "reindex", "cluster", "analyze", "attach", "detach", "set",
    "begin", "start", "commit", "rollback", "savepoint", "release", "lock",
}
READ_ONLY = {"select", "show", "describe", "desc", "values", "table"}


def strip_literals_and_comments(sql: str) -> str:
    pattern = re.compile(
        r"--[^\n]*(?:\n|$)|/\*.*?\*/|'(?:''|[^'])*'|\"(?:\"\"|[^\"])*\"|`(?:``|[^`])*`",
        re.DOTALL,
    )
    return pattern.sub(" ", sql)


def classify(sql: str) -> dict[str, object]:
    clean = strip_literals_and_comments(sql).strip().lower()
    words = re.findall(r"[a-z_]+", clean)
    reasons: list[str] = []

    if not words:
        return {"classification": "unknown", "confirmation_required": True,
                "reasons": ["empty or unrecognized SQL"]}

    if ";" in clean.rstrip(";"):
        reasons.append("multiple statements detected")

    hits = sorted(set(words) & MUTABLE)
    if hits:
        reasons.append("mutable or transactional keywords: " + ", ".join(hits))

    if re.search(r"\bfor\s+(update|share|no\s+key\s+update|key\s+share)\b", clean):
        reasons.append("locking SELECT clause detected")

    if words[0] in {"pragma", "with", "explain"}:
        reasons.append(f"{words[0].upper()} requires engine-aware review")

    if hits or any("locking" in reason for reason in reasons):
        result = "mutable"
    elif reasons or words[0] not in READ_ONLY:
        result = "unknown"
        if words[0] not in READ_ONLY:
            reasons.append(f"unrecognized leading keyword: {words[0]}")
    else:
        result = "read-only"
        reasons.append("recognized read-only statement")

    return {
        "classification": result,
        "confirmation_required": result != "read-only",
        "reasons": reasons,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument("--sql", help="SQL text to classify")
    source.add_argument("--file", help="UTF-8 file containing SQL")
    args = parser.parse_args()

    try:
        sql = args.sql if args.sql is not None else open(args.file, encoding="utf-8").read()
    except OSError as exc:
        print(json.dumps({"error": str(exc)}, ensure_ascii=False), file=sys.stderr)
        return 2

    print(json.dumps(classify(sql), ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
