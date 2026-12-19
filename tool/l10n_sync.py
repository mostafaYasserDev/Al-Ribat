#!/usr/bin/env python3
"""Synchronizes lib/l10n/app_{en,id,tr,fr,ur}.arb with app_ar.arb (source of truth).

Features:
  - Detects missing, empty, or placeholder-mismatched keys per locale.
  - Tracks short SHA-256 hashes of Arabic source strings in lib/l10n/.l10n_hashes.json
    so modified Arabic copy is flagged as STALE across all 5 target locales.
  - Detects and removes orphaned keys (`--prune`) deleted from app_ar.arb.

Usage:
  python3 tool/l10n_sync.py
      Check parity, stale translations, and orphaned keys.

  python3 tool/l10n_sync.py --export-missing missing.json
      Export missing + stale keys (with Arabic source text) for translation.

  python3 tool/l10n_sync.py --import-json translated.json
      Merge translated {"key": {"en": "...", ...}} into ARB files, update source
      hashes for those keys, and run `flutter gen-l10n`.

  python3 tool/l10n_sync.py --prune
      Delete keys from en/id/tr/fr/ur and .l10n_hashes.json that were removed
      from app_ar.arb.

  python3 tool/l10n_sync.py --init-hashes
      Snapshot current app_ar.arb hashes into lib/l10n/.l10n_hashes.json.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import re
import subprocess

L10N_DIR = pathlib.Path("lib/l10n")
HASHES_PATH = L10N_DIR / ".l10n_hashes.json"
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


def _hash_text(value: str) -> str:
    return hashlib.sha256(value.encode("utf-8")).hexdigest()[:8]


def _load_hashes() -> dict[str, str]:
    if not HASHES_PATH.exists():
        return {}
    return json.loads(HASHES_PATH.read_text(encoding="utf-8"))


def _save_hashes(hashes: dict[str, str]) -> None:
    ordered = {k: hashes[k] for k in sorted(hashes)}
    HASHES_PATH.write_text(
        json.dumps(ordered, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )


def find_issues() -> tuple[dict[str, list[str]], list[str], list[str], dict[str, list[str]]]:
    ar_data = _load_arb(SOURCE_LOCALE)
    ar_keys = sorted(k for k in ar_data if not k.startswith("@"))
    ar_key_set = set(ar_keys)
    saved_hashes = _load_hashes()

    missing_by_locale: dict[str, list[str]] = {}
    orphans_by_locale: dict[str, list[str]] = {}
    errors: list[str] = []

    stale_keys: list[str] = []
    if saved_hashes:
        for k in ar_keys:
            cur_h = _hash_text(str(ar_data[k]))
            if k in saved_hashes and saved_hashes[k] != cur_h:
                stale_keys.append(k)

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

        orphans = sorted(k for k in data if not k.startswith("@") and k not in ar_key_set)
        if orphans:
            orphans_by_locale[code] = orphans

    return missing_by_locale, errors, stale_keys, orphans_by_locale


def init_hashes() -> int:
    ar_data = _load_arb(SOURCE_LOCALE)
    hashes = {
        k: _hash_text(str(ar_data[k]))
        for k in sorted(ar_data)
        if not k.startswith("@")
    }
    _save_hashes(hashes)
    print(f"Saved {len(hashes)} source hashes to {HASHES_PATH}")
    return 0


def prune_orphans() -> int:
    ar_data = _load_arb(SOURCE_LOCALE)
    ar_key_set = {k for k in ar_data if not k.startswith("@")}
    removed = 0

    for code in TARGET_LOCALES:
        data = _load_arb(code)
        to_remove = [k for k in data if not k.startswith("@") and k not in ar_key_set]
        if to_remove:
            for k in to_remove:
                del data[k]
                removed += 1
            _save_arb(code, data)

    hashes = _load_hashes()
    if hashes:
        hash_removed = [k for k in list(hashes) if k not in ar_key_set]
        for k in hash_removed:
            del hashes[k]
        if hash_removed:
            _save_hashes(hashes)

    print(f"Pruned {removed} orphaned key entry/entries across {len(TARGET_LOCALES)} locales.")
    return subprocess.call(["flutter", "gen-l10n"]) if removed else 0


def export_missing(out_path: str) -> int:
    ar_data = _load_arb(SOURCE_LOCALE)
    missing_by_locale, _, stale_keys, _ = find_issues()
    all_keys = sorted({k for ks in missing_by_locale.values() for k in ks} | set(stale_keys))
    stale_set = set(stale_keys)
    payload = {
        k: {
            "ar": ar_data[k],
            "reason": "stale" if k in stale_set else "missing",
            "missing_in": (
                TARGET_LOCALES
                if k in stale_set
                else [c for c, ks in missing_by_locale.items() if k in ks]
            ),
        }
        for k in all_keys
    }
    pathlib.Path(out_path).write_text(
        json.dumps(payload, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    print(
        f"Exported {len(all_keys)} key(s) to {out_path} "
        f"({len(stale_keys)} stale, {len(all_keys) - len(stale_keys)} missing)"
    )
    return 0


def import_json(in_path: str) -> int:
    payload = json.loads(pathlib.Path(in_path).read_text(encoding="utf-8"))
    if not isinstance(payload, dict):
        print("Error: input JSON must be an object mapping key -> {locale: text}")
        return 1

    ar_data = _load_arb(SOURCE_LOCALE)
    targets = {code: _load_arb(code) for code in TARGET_LOCALES}
    hashes = _load_hashes()
    updated = 0

    for key, vals in payload.items():
        if not isinstance(vals, dict):
            continue
        if SOURCE_LOCALE in vals and str(vals[SOURCE_LOCALE]).strip():
            ar_data[key] = vals[SOURCE_LOCALE]
        all_targets_present = True
        for code in TARGET_LOCALES:
            if code in vals and str(vals[code]).strip():
                targets[code][key] = vals[code]
                updated += 1
            elif key not in targets[code]:
                all_targets_present = False
        if key in ar_data and all_targets_present:
            hashes[key] = _hash_text(str(ar_data[key]))

    _save_arb(SOURCE_LOCALE, ar_data)
    for code, data in targets.items():
        _save_arb(code, data)
    _save_hashes(hashes)

    print(f"Merged {updated} translated entries across {len(TARGET_LOCALES)} locales.")
    return subprocess.call(["flutter", "gen-l10n"])


def main() -> int:
    parser = argparse.ArgumentParser(description="Sync Al-Ribat ARB files.")
    parser.add_argument("--export-missing", metavar="FILE")
    parser.add_argument("--import-json", metavar="FILE")
    parser.add_argument("--prune", action="store_true")
    parser.add_argument("--init-hashes", action="store_true")
    args = parser.parse_args()

    if args.init_hashes:
        return init_hashes()
    if args.prune:
        return prune_orphans()
    if args.export_missing:
        return export_missing(args.export_missing)
    if args.import_json:
        return import_json(args.import_json)

    missing_by_locale, errors, stale_keys, orphans_by_locale = find_issues()
    if not missing_by_locale and not errors and not stale_keys and not orphans_by_locale:
        print("ARB sync: OK (all 6 locales are 100% synchronized, no stale or orphan keys).")
        return 0

    for code, keys in missing_by_locale.items():
        print(f"{code}: {len(keys)} missing/empty key(s)")
    if stale_keys:
        print(f"stale (Arabic source changed): {len(stale_keys)} key(s)")
        for k in stale_keys[:20]:
            print(f"  ~ {k}")
    for code, keys in orphans_by_locale.items():
        print(f"{code}: {len(keys)} orphaned key(s) (run --prune)")
    for err in errors:
        print("  !", err)
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
