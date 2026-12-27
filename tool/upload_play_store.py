#!/usr/bin/env python3
"""Automated Google Play Store listing & graphics uploader for Al-Ribat.

Parses localized store-listing markdown files (ar, en, id, tr, fr, ur) and
uploads text listings, phone screenshots, feature graphics, and app icon
via the Google Play Developer API (androidpublisher v3).

Credentials are read locally from `google play/keystore/service-account.json`
(gitignored — NEVER commit this file), or from `--credentials` /
`$GOOGLE_PLAY_SERVICE_ACCOUNT`.

Usage:
  # Validate all 6 listings and assets locally (no API credentials required):
  python3 tool/upload_play_store.py --dry-run

  # Upload and validate on Google Play without committing:
  python3 tool/upload_play_store.py

  # Upload and commit changes to Google Play Console:
  python3 tool/upload_play_store.py --commit

  # Upload only specific locales or assets:
  python3 tool/upload_play_store.py --locales ar,ur --skip-icon --commit
"""

from __future__ import annotations

import argparse
import os
import re
import sys
from pathlib import Path
from typing import Dict, List, Tuple

ROOT = Path(__file__).resolve().parent.parent
STORE_DIR = ROOT / "google play" / "store-listing"
DEFAULT_CREDENTIALS = ROOT / "google play" / "keystore" / "service-account.json"
DEFAULT_PACKAGE = "com.mostafayasser.alribat.app"

# Internal locale folder/file key -> Google Play Console language tag
LOCALE_MAP: Dict[str, str] = {
    "ar": "ar",
    "en": "en-US",
    "id": "id",
    "tr": "tr-TR",
    "fr": "fr-FR",
    "ur": "ur",
}

CHAR_LIMITS = {
    "title": 30,
    "short_description": 80,
    "full_description": 4000,
}

# Section header prefixes across Arabic and English markdown templates
SECTION_PATTERNS = {
    "title": re.compile(r"^##\s+(?:اسم التطبيق|App name)", re.IGNORECASE),
    "short_description": re.compile(
        r"^##\s+(?:الوصف القصير|Short description)", re.IGNORECASE
    ),
    "full_description": re.compile(
        r"^##\s+(?:الوصف الكامل|Full description)", re.IGNORECASE
    ),
}


def parse_listing_markdown(path: Path) -> Dict[str, str]:
    """Extract title, short_description, and full_description fenced blocks."""
    lines = path.read_text(encoding="utf-8").splitlines()
    result: Dict[str, str] = {}
    current_key: str | None = None
    in_fence = False
    buf: List[str] = []

    for line in lines:
        if not in_fence:
            matched_key = None
            for key, pattern in SECTION_PATTERNS.items():
                if pattern.match(line.strip()):
                    matched_key = key
                    break
            if matched_key is not None:
                current_key = matched_key
                buf = []
                continue
            if current_key is not None and line.strip().startswith("```"):
                in_fence = True
                buf = []
                continue
        else:
            if line.strip().startswith("```"):
                assert current_key is not None
                result[current_key] = "\n".join(buf).strip()
                current_key = None
                in_fence = False
                buf = []
            else:
                buf.append(line)

    missing = [k for k in CHAR_LIMITS if k not in result or not result[k]]
    if missing:
        raise ValueError(f"{path.name}: missing required sections: {', '.join(missing)}")

    return result


def validate_image(path: Path, expected_size: Tuple[int, int] | None = None) -> str:
    """Validate PNG exists, optionally check dimensions and RGB opacity."""
    if not path.is_file():
        return f"MISSING: {path.relative_to(ROOT)}"
    try:
        from PIL import Image

        with Image.open(path) as img:
            size = img.size
            mode = img.mode
            if expected_size and size != expected_size:
                return (
                    f"BAD SIZE {size[0]}x{size[1]} (expected "
                    f"{expected_size[0]}x{expected_size[1]}): {path.relative_to(ROOT)}"
                )
            if mode == "RGBA":
                return f"ALPHA NOT ALLOWED (mode={mode}): {path.relative_to(ROOT)}"
    except ImportError:
        pass
    return ""


def collect_assets(locales: List[str]) -> Tuple[Dict[str, dict], List[str]]:
    """Parse all listings and check image paths/sizes/limits."""
    bundle: Dict[str, dict] = {}
    errors: List[str] = []

    icon_path = STORE_DIR / "graphics" / "icon-512.png"
    icon_err = validate_image(icon_path, (512, 512))
    if icon_err:
        errors.append(icon_err)

    for lang in locales:
        if lang not in LOCALE_MAP:
            errors.append(f"Unknown locale '{lang}'. Supported: {', '.join(LOCALE_MAP)}")
            continue
        md_path = STORE_DIR / f"play-store-{lang}.md"
        if not md_path.is_file():
            errors.append(f"MISSING markdown: {md_path.relative_to(ROOT)}")
            continue

        try:
            listing = parse_listing_markdown(md_path)
        except ValueError as exc:
            errors.append(str(exc))
            continue

        for field, limit in CHAR_LIMITS.items():
            length = len(listing[field])
            if length > limit:
                errors.append(
                    f"{lang} {field}: {length}/{limit} chars (exceeds Play Console limit)"
                )

        screenshots_dir = STORE_DIR / f"screenshots-{lang}"
        screenshots = sorted(screenshots_dir.glob("phone-*.png"))
        if len(screenshots) < 2:
            errors.append(
                f"{lang} screenshots: found {len(screenshots)} in "
                f"{screenshots_dir.relative_to(ROOT)} (need at least 2)"
            )
        for shot in screenshots:
            err = validate_image(shot, (1080, 1920))
            if err:
                errors.append(err)

        tablet7_dir = STORE_DIR / f"screenshots-tablet7-{lang}"
        tablet7_shots = sorted(tablet7_dir.glob("tablet7-*.png")) if tablet7_dir.is_dir() else []
        for shot in tablet7_shots:
            err = validate_image(shot, (1200, 1920))
            if err:
                errors.append(err)

        tablet10_dir = STORE_DIR / f"screenshots-tablet10-{lang}"
        tablet10_shots = sorted(tablet10_dir.glob("tablet10-*.png")) if tablet10_dir.is_dir() else []
        for shot in tablet10_shots:
            err = validate_image(shot, (1920, 1200))
            if err:
                errors.append(err)

        feature_path = STORE_DIR / f"graphics-{lang}" / "feature-graphic-1024x500.png"
        feat_err = validate_image(feature_path, (1024, 500))
        if feat_err:
            errors.append(feat_err)

        bundle[lang] = {
            "play_locale": LOCALE_MAP[lang],
            "md_path": md_path,
            "listing": listing,
            "screenshots": screenshots,
            "tablet7_screenshots": tablet7_shots,
            "tablet10_screenshots": tablet10_shots,
            "feature_graphic": feature_path,
            "icon": icon_path,
        }

    return bundle, errors


def print_summary(bundle: Dict[str, dict]) -> None:
    print("\n=== Google Play Store Listing Summary ===")
    print(f"Package: {DEFAULT_PACKAGE}")
    for lang, data in bundle.items():
        lst = data["listing"]
        print(
            f"\n[{lang} -> {data['play_locale']}]"
            f"\n  Title ({len(lst['title'])}/30): {lst['title']}"
            f"\n  Short ({len(lst['short_description'])}/80): {lst['short_description']}"
            f"\n  Full  ({len(lst['full_description'])}/4000 chars)"
            f"\n  Screenshots: {len(data['screenshots'])} phone, "
            f"{len(data['tablet7_screenshots'])} tablet7, "
            f"{len(data['tablet10_screenshots'])} tablet10"
            f"\n  Feature Graphic: {data['feature_graphic'].relative_to(ROOT)}"
        )


def upload_to_play_store(
    bundle: Dict[str, dict],
    package_name: str,
    credentials_path: Path,
    *,
    commit: bool,
    changes_not_sent_for_review: bool,
    skip_text: bool,
    skip_images: bool,
    skip_icon: bool,
    icon_locale: str,
    aab_path: Path | None = None,
    track: str = "production",
    release_name: str | None = None,
    release_notes: List[Dict[str, str]] | None = None,
) -> int:
    try:
        from google.oauth2 import service_account
        from googleapiclient.discovery import build
        from googleapiclient.http import MediaFileUpload
    except ImportError:
        print(
            "\nERROR: Missing Google API client libraries.\n"
            "Install them with:\n"
            "  pip install google-api-python-client google-auth\n",
            file=sys.stderr,
        )
        return 2

    if not credentials_path.is_file():
        print(
            f"\nERROR: Service account key not found at:\n  {credentials_path}\n"
            "Create a Google Cloud Service Account with 'Manage store presence' "
            "permission in Play Console and save its JSON key there "
            "(it is already gitignored).\n",
            file=sys.stderr,
        )
        return 2

    scopes = ["https://www.googleapis.com/auth/androidpublisher"]
    creds = service_account.Credentials.from_service_account_file(
        str(credentials_path), scopes=scopes
    )
    service = build("androidpublisher", "v3", credentials=creds, cache_discovery=False)

    print(f"\nOpening Play Console edit for {package_name} ...")
    edit = service.edits().insert(body={}, packageName=package_name).execute()
    edit_id = edit["id"]
    print(f"Edit ID: {edit_id}")

    try:
        for lang, data in bundle.items():
            play_locale = data["play_locale"]
            lst = data["listing"]

            if not skip_text:
                print(f"  -> Updating listing text [{play_locale}] ...")
                service.edits().listings().update(
                    packageName=package_name,
                    editId=edit_id,
                    language=play_locale,
                    body={
                        "language": play_locale,
                        "title": lst["title"],
                        "shortDescription": lst["short_description"],
                        "fullDescription": lst["full_description"],
                    },
                ).execute()

            if not skip_images:
                # Replace phone screenshots
                print(
                    f"  -> Replacing {len(data['screenshots'])} phoneScreenshots "
                    f"[{play_locale}] ..."
                )
                service.edits().images().deleteall(
                    packageName=package_name,
                    editId=edit_id,
                    language=play_locale,
                    imageType="phoneScreenshots",
                ).execute()
                for shot in data["screenshots"]:
                    media = MediaFileUpload(str(shot), mimetype="image/png", resumable=False)
                    service.edits().images().upload(
                        packageName=package_name,
                        editId=edit_id,
                        language=play_locale,
                        imageType="phoneScreenshots",
                        media_body=media,
                    ).execute()

                for image_type, key in [
                    ("sevenInchScreenshots", "tablet7_screenshots"),
                    ("tenInchScreenshots", "tablet10_screenshots"),
                ]:
                    t_shots = data.get(key) or []
                    if t_shots:
                        print(
                            f"  -> Replacing {len(t_shots)} {image_type} "
                            f"[{play_locale}] ..."
                        )
                        service.edits().images().deleteall(
                            packageName=package_name,
                            editId=edit_id,
                            language=play_locale,
                            imageType=image_type,
                        ).execute()
                        for shot in t_shots:
                            media = MediaFileUpload(str(shot), mimetype="image/png", resumable=False)
                            service.edits().images().upload(
                                packageName=package_name,
                                editId=edit_id,
                                language=play_locale,
                                imageType=image_type,
                                media_body=media,
                            ).execute()

                # Replace feature graphic
                print(f"  -> Replacing featureGraphic [{play_locale}] ...")
                service.edits().images().deleteall(
                    packageName=package_name,
                    editId=edit_id,
                    language=play_locale,
                    imageType="featureGraphic",
                ).execute()
                feat_media = MediaFileUpload(
                    str(data["feature_graphic"]),
                    mimetype="image/png",
                    resumable=False,
                )
                service.edits().images().upload(
                    packageName=package_name,
                    editId=edit_id,
                    language=play_locale,
                    imageType="featureGraphic",
                    media_body=feat_media,
                ).execute()

            if not skip_icon and lang == icon_locale:
                print(f"  -> Replacing app icon (512x512) [{play_locale}] ...")
                service.edits().images().deleteall(
                    packageName=package_name,
                    editId=edit_id,
                    language=play_locale,
                    imageType="icon",
                ).execute()
                icon_media = MediaFileUpload(
                    str(data["icon"]), mimetype="image/png", resumable=False
                )
                service.edits().images().upload(
                    packageName=package_name,
                    editId=edit_id,
                    language=play_locale,
                    imageType="icon",
                    media_body=icon_media,
                ).execute()

        if aab_path is not None:
            if not aab_path.is_file():
                raise FileNotFoundError(f"AAB not found: {aab_path}")
            print(
                f"  -> Uploading App Bundle {aab_path.name} "
                f"({aab_path.stat().st_size / (1024 * 1024):.1f} MB) ..."
            )
            bundle_media = MediaFileUpload(
                str(aab_path),
                mimetype="application/octet-stream",
                resumable=True,
                chunksize=4 * 1024 * 1024,
            )
            uploaded_bundle = (
                service.edits()
                .bundles()
                .upload(
                    packageName=package_name,
                    editId=edit_id,
                    media_body=bundle_media,
                )
                .execute()
            )
            version_code = str(uploaded_bundle["versionCode"])
            print(f"     Uploaded versionCode={version_code}")

            release_body: Dict[str, object] = {
                "versionCodes": [version_code],
                "status": "completed",
            }
            if release_name:
                release_body["name"] = release_name
            if release_notes:
                release_body["releaseNotes"] = release_notes

            print(f"  -> Updating track '{track}' with versionCode={version_code} ...")
            service.edits().tracks().update(
                packageName=package_name,
                editId=edit_id,
                track=track,
                body={"track": track, "releases": [release_body]},
            ).execute()

        print("\nValidating edit ...")
        service.edits().validate(packageName=package_name, editId=edit_id).execute()
        print("Validation PASSED.")

        if commit:
            print("Committing edit to Google Play Console ...")
            service.edits().commit(
                packageName=package_name,
                editId=edit_id,
                changesNotSentForReview=changes_not_sent_for_review,
            ).execute()
            print("SUCCESS: Edit committed to Google Play Console.")
        else:
            print(
                "No --commit flag passed; deleting temporary edit without publishing.\n"
                "Re-run with --commit when ready to publish these changes."
            )
            service.edits().delete(packageName=package_name, editId=edit_id).execute()
        return 0
    except Exception:
        print("\nUpload failed; cleaning up temporary edit ...", file=sys.stderr)
        try:
            service.edits().delete(packageName=package_name, editId=edit_id).execute()
        except Exception:
            pass
        raise


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Upload Al-Ribat store listings and graphics to Google Play Console."
    )
    parser.add_argument(
        "--package",
        default=DEFAULT_PACKAGE,
        help=f"Android package name (default: {DEFAULT_PACKAGE})",
    )
    parser.add_argument(
        "--credentials",
        type=Path,
        default=Path(os.environ.get("GOOGLE_PLAY_SERVICE_ACCOUNT", DEFAULT_CREDENTIALS)),
        help=f"Path to service account JSON key (default: {DEFAULT_CREDENTIALS})",
    )
    parser.add_argument(
        "--locales",
        default=",".join(LOCALE_MAP.keys()),
        help=f"Comma-separated locale keys (default: {','.join(LOCALE_MAP.keys())})",
    )
    parser.add_argument(
        "--icon-locale",
        default="ar",
        help="Locale to upload the 512x512 app icon under (default: ar)",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Parse listings and validate images locally without calling Play API.",
    )
    parser.add_argument(
        "--commit",
        action="store_true",
        help="Commit the Play Console edit (otherwise validates and discards edit).",
    )
    parser.add_argument(
        "--changes-not-sent-for-review",
        action="store_true",
        help="Commit with changesNotSentForReview=true (useful if app has draft/rejected changes).",
    )
    parser.add_argument("--skip-text", action="store_true", help="Skip listing copy.")
    parser.add_argument(
        "--skip-images",
        action="store_true",
        help="Skip phone screenshots and feature graphics.",
    )
    parser.add_argument("--skip-icon", action="store_true", help="Skip 512x512 app icon.")
    parser.add_argument(
        "--aab",
        type=Path,
        default=None,
        help="Optional path to signed .aab bundle to upload and release on --track.",
    )
    parser.add_argument(
        "--track",
        default="production",
        help="Release track for --aab (default: production).",
    )
    parser.add_argument(
        "--release-name",
        default=None,
        help="Optional release name (e.g. '2.3.1 (6)').",
    )
    parser.add_argument(
        "--release-notes-ar",
        default=None,
        help="Optional Arabic release notes text (<=500 chars).",
    )
    parser.add_argument(
        "--release-notes-en",
        default=None,
        help="Optional English (en-US) release notes text (<=500 chars).",
    )

    args = parser.parse_args()
    locales = [x.strip() for x in args.locales.split(",") if x.strip()]

    bundle, errors = collect_assets(locales)
    print_summary(bundle)

    if errors:
        print("\n=== Validation Errors ===", file=sys.stderr)
        for err in errors:
            print(f"  - {err}", file=sys.stderr)
        return 1

    print("\nLocal validation: OK (all listings and images verified).")

    if args.dry_run:
        return 0

    release_notes: List[Dict[str, str]] = []
    if args.release_notes_ar:
        release_notes.append({"language": "ar", "text": args.release_notes_ar})
    if args.release_notes_en:
        release_notes.append({"language": "en-US", "text": args.release_notes_en})

    return upload_to_play_store(
        bundle,
        args.package,
        args.credentials,
        commit=args.commit,
        changes_not_sent_for_review=args.changes_not_sent_for_review,
        skip_text=args.skip_text,
        skip_images=args.skip_images,
        skip_icon=args.skip_icon,
        icon_locale=args.icon_locale,
        aab_path=args.aab,
        track=args.track,
        release_name=args.release_name,
        release_notes=release_notes or None,
    )


if __name__ == "__main__":
    raise SystemExit(main())
