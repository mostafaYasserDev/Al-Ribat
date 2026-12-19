#!/usr/bin/env python3
"""Audits remaining hardcoded Arabic UI string literals across lib/."""

from __future__ import annotations

import json
import pathlib
import re
import sys

AR_RE = re.compile(r"[\u0600-\u06FF]")
PLACEHOLDER_RE = re.compile(r"\{([a-zA-Z_][a-zA-Z0-9_]*)\}")

# Non-UI internal NLP/search/keyword files (explicitly allowlisted).
ALLOWLIST_FILES = {
    "lib/core/theme/app_icons_mapping.dart",
    "lib/features/brain_dump/data/smart_triage_service.dart",
    "lib/features/prayer/data/location_search_service.dart",
    "lib/features/ai_assistant/data/local_reflection_summarizer.dart",
    "lib/features/prayer/domain/location_prayer_defaults.dart",
}


def check_arb_parity() -> list[str]:
    errors: list[str] = []
    ar_path = pathlib.Path("lib/l10n/app_ar.arb")
    ar_data = json.loads(ar_path.read_text(encoding="utf-8"))
    ar_keys = {k for k in ar_data if not k.startswith("@")}

    for code in ["en", "id", "tr", "fr", "ur"]:
        p = pathlib.Path(f"lib/l10n/app_{code}.arb")
        data = json.loads(p.read_text(encoding="utf-8"))
        keys = {k for k in data if not k.startswith("@")}
        missing = sorted(ar_keys - keys)
        if missing:
            errors.append(f"{p}: missing keys {missing}")
        for k in sorted(ar_keys & keys):
            val = str(data[k]).strip()
            if not val:
                errors.append(f"{p}: empty value for '{k}'")
            expected_ph = set(PLACEHOLDER_RE.findall(str(ar_data[k])))
            actual_ph = set(PLACEHOLDER_RE.findall(val))
            if expected_ph != actual_ph:
                errors.append(
                    f"{p}: placeholder mismatch for '{k}' "
                    f"(expected {expected_ph}, got {actual_ph})"
                )
    return errors


def scan_hardcoded_ui() -> list[tuple[int, str]]:
    results: list[tuple[int, str]] = []
    for p in sorted(pathlib.Path("lib").rglob("*.dart")):
        posix = p.as_posix()
        if posix.startswith("lib/l10n/") or posix in ALLOWLIST_FILES:
            continue
        hits = 0
        for line in p.read_text(encoding="utf-8").splitlines():
            s = line.strip()
            if s.startswith("//") or s.startswith("///") or s.startswith("*"):
                continue
            if AR_RE.search(line) and ("'" in line or '"' in line):
                hits += 1
        if hits > 0:
            results.append((hits, posix))
    results.sort(reverse=True)
    return results


def main() -> int:
    arb_errors = check_arb_parity()
    if arb_errors:
        print("ARB PARITY ERRORS:")
        for err in arb_errors:
            print("  -", err)
        return 1

    hits = scan_hardcoded_ui()
    total_lines = sum(h for h, _ in hits)
    print(f"ARB parity: OK (6 locales synchronized)")
    print(f"Remaining UI/catalog files with Arabic literals: {len(hits)}")
    print(f"Remaining UI/catalog lines: {total_lines}")
    if "--top" in sys.argv:
        for count, path in hits[:20]:
            print(f"  {count:4d}  {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
