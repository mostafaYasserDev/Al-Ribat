#!/usr/bin/env python3
"""Synchronizes lib/l10n/app_{en,id,tr,fr,ur}.arb with app_ar.arb (source of truth).

Usage:
  python3 tool/l10n_sync.py
      Show missing, empty, or placeholder-mismatched keys per locale.

  python3 tool/l10n_sync.py --export-missing missing.json
      Export missing keys (with Arabic source text) for AI/human translation.

  python3 tool/l10n_sync.py --import-json translated.json
      Merge translated {"key": {"en": "...", "id": "...", ...}} into ARB files
      and regenerate localizations via `flutter gen-l10n`.
"""

from __future__ import annotations

import argparse
import json
import pathlib
import re
import subprocess
import sys

L10N_DIR = pathlib.Path("lib/l10n")
SOURCE_LOCALE = "ar"
TARGET_LOCALES = ["en", "id", "tr", "fr", "ur"]
PLACEHOLDER_RE = re.compile(r"\{([a-zA-Z_][a-zA-Z0-9_]*)\}")


def _load_arb(code: str) -> dict:
    return json.loads((L10N_DIR / f"app_{code}.arb").read_text(encoding="utf-8"))


def _save_arb(code: str, data: dict) -> None:
    path = L10N_DIR / f"app_{code}.arb"
    path.write_text(
        json.dumps(data, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )


def find_issues() -> tuple[dict[str, list[str]], list[str]]:
    ar_data = _load_arb(SOURCE_LOCALE)
    ar_keys = sorted(k for k in ar_data if not k.startswith("@"))
    missing_by_locale: dict[str, list[str]] = {}
    errors: list[str] = []

    for code in TARGET_LOCALES:
        data = _load_arb(code)
        missing: list[str] = []
        for k in ar_keys:
            if k not in data:
                missing.append(k)
                continue
            val = str(data[k]).strip()
            if not val:
                missing.append(k)
                errors.append(f"{code}: empty value for '{k}'")
                continue
            expected_ph = set(PLACEHOLDER_RE.findall(str(ar_data[k])))
            actual_ph = set(PLACEHOLDER_RE.findall(val))
            if expected_ph != actual_ph:
                errors.append(
                    f"{code}: placeholder mismatch for '{k}' "
                    f"(expected {sorted(expected_ph)}, got {sorted(actual_ph)})"
                )
        if missing:
            missing_by_locale[code] = missing
    return missing_by_locale, errors


def export_missing(out_path: str) -> int:
    ar_data = _load_arb(SOURCE_LOCALE)
    missing_by_locale, _ = find_issues()
    all_missing = sorted({k for ks in missing_by_locale.values() for k in ks})
    payload = {
        k: {
            "ar": ar_data[k],
            "missing_in": [c for c, ks in missing_by_locale.items() if k in ks],
        }
        for k in all_missing
    }
    pathlib.Path(out_path).write_text(
        json.dumps(payload, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    print(f"Exported {len(all_missing)} missing key(s) to {out_path}")
    return 0


def import_json(in_path: str) -> int:
    payload = json.loads(pathlib.Path(in_path).read_text(encoding="utf-8"))
    if not isinstance(payload, dict):
        print("Error: input JSON must be an object mapping key -> {locale: text}")
        return 1

    ar_data = _load_arb(SOURCE_LOCALE)
    targets = {code: _load_arb(code) for code in TARGET_LOCALES}
    updated = 0

    for key, vals in payload.items():
        if not isinstance(vals, dict):
            continue
        if SOURCE_LOCALE in vals and str(vals[SOURCE_LOCALE]).strip():
            ar_data[key] = vals[SOURCE_LOCALE]
        for code in TARGET_LOCALES:
            if code in vals and str(vals[code]).strip():
                targets[code][key] = vals[code]
                updated += 1

    _save_arb(SOURCE_LOCALE, ar_data)
    for code, data in targets.items():
        _save_arb(code, data)

    print(f"Merged {updated} translated entries across {len(TARGET_LOCALES)} locales.")
    return subprocess.call(["flutter", "gen-l10n"])


def main() -> int:
    parser = argparse.ArgumentParser(description="Sync Al-Ribat ARB files.")
    parser.add_argument("--export-missing", metavar="FILE")
    parser.add_argument("--import-json", metavar="FILE")
    args = parser.parse_args()

    if args.export_missing:
        return export_missing(args.export_missing)
    if args.import_json:
        return import_json(args.import_json)

    missing_by_locale, errors = find_issues()
    if not missing_by_locale and not errors:
        print("ARB sync: OK (all 6 locales are 100% synchronized).")
        return 0

    for code, keys in missing_by_locale.items():
        print(f"{code}: {len(keys)} missing/empty key(s)")
    for err in errors:
        print("  !", err)
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
