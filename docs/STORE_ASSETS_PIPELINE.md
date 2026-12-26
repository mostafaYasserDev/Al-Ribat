# Store Assets & Localized Screenshots Pipeline

Single source of truth for generating all localized Google Play Store screenshots, feature graphics, and website phone mockups across all **6 supported locales**: `ar`, `en`, `id`, `tr`, `fr`, `ur`.

## One-Command Regeneration

Whenever UI screens, copy, or theme polish changes meaningfully, regenerate every store & website asset in one command:

```bash
bash tool/generate_store_assets.sh
```

What this runs:
1. **`flutter test tool/store_screenshots_test.dart --no-pub`**
   - Loads all bundled `ThmanyahSans` weights + `MaterialIcons` + `CupertinoIcons`.
   - Seeds Hive with rich, culturally natural sample data for each locale (tasks, streaks, projects, focus sessions, reflections) — **no empty states**.
   - Captures 6 real screens at `390×844 @ 3x` (`1170×2532` px) into `google play/store-listing/raw/<lang>/phone-01..06.png`:
     - `phone-01.png`: Today & Prayers (Home)
     - `phone-02.png`: Projects & Templates
     - `phone-03.png`: Deep Focus
     - `phone-04.png`: Reflections
     - `phone-05.png`: Statistics
     - `phone-06.png`: Settings & Privacy
2. **`python3 tool/compose_store_graphics.py`**
   - Uses headless Google Chrome (`--headless=new`) for pixel-perfect Arabic/Urdu shaping, CSS gradients, and layered phone bezels.
   - Outputs opaque RGB PNGs (required by Google Play):
     - `google play/store-listing/screenshots-<lang>/phone-01..06.png` (`1080×1920`)
     - `google play/store-listing/graphics-<lang>/feature-graphic-1024x500.png` (`1024×500`)
     - `site/assets/screenshots/<lang>/phone-01..06.png` (`390×844` optimized for fast web load)
   - Syncs `ar` to legacy folders (`screenshots/`, `graphics/`, and `site/assets/phone-0*.png`) for backwards compatibility.

## Prerequisites
- Flutter SDK (`~/snap/flutter/common/flutter/...` for `MaterialIcons-Regular.otf`)
- `google-chrome` (or `chromium`)
- Python 3 + `Pillow`

## Where Things Live
- Capture test: `tool/store_screenshots_test.dart` (outside `test/` so normal `flutter test` stays fast)
- Compositor script: `tool/compose_store_graphics.py` (headlines, badges, prayer-phase palettes)
- Store listing ASO copy: `google play/store-listing/play-store-{ar,en,id,tr,fr,ur}.md`
- Website dynamic screenshot swap: `site/index.html` (`data-screen="01..06"`) + `site/i18n.js` (`applyLang`)
- Note: `google play/store-listing/raw/` is generated intermediate data and can be recreated anytime.

## One-Command Upload to Google Play Console

Upload all 6 localized listings (title, short & full descriptions), phone screenshots, feature graphics, and the 512×512 app icon automatically via the Google Play Developer API (`androidpublisher v3`):

```bash
# 1. Local validation only (no credentials required):
python3 tool/upload_play_store.py --dry-run

# 2. Validate against Play Console without publishing:
python3 tool/upload_play_store.py

# 3. Upload and commit changes:
python3 tool/upload_play_store.py --commit

# Optional: update only specific locales or skip icon/text/images:
python3 tool/upload_play_store.py --locales ar,ur --skip-icon --commit
```

### One-Time Service Account Setup
1. Install Python dependencies (if not installed):
   ```bash
   pip install --user google-api-python-client google-auth
   ```
   (Or use a virtualenv if your system Python is externally managed.)
2. Create a Service Account in Google Cloud Console with the **Google Play Android Developer API** enabled.
3. Download its JSON key and save it locally ONLY at:
   `google play/keystore/service-account.json`
   (already ignored by `google play/.gitignore` — never commit it!).
4. In **Google Play Console → Users and permissions**, invite the Service Account email and grant **Manage store presence** for `com.mostafayasser.alribat.app`.

## SEO & GEO Static Website Build

After changing `site/i18n.js`, store graphics, or FAQ copy, regenerate all 6 pre-rendered static locale pages (`/`, `/en/`, `/id/`, `/tr/`, `/fr/`, `/ur/`), `sitemap.xml`, `robots.txt`, `manifest.json`, `_headers`, `llms.txt`, `llms-full.txt`, and localized `og-<lang>.png` images:

```bash
python3 tool/build_site_seo.py
node --check site/i18n.js
```

## Google Play Free Growth Notes
- **Localized Store Listings** (all 6 languages) & **Custom Store Listings** (by country: EG/SA, ID, TR, PK, FR/GB/US) are **100% free**.
- **Promotional Content** (seasonal calendar: Sha'ban/Ramadan, Shawwal, Dhul-Hijjah, Hijri New Year) is **100% free** inside Play Console and earns extra discovery surfaces in the Apps tab.
- **Store Listing Experiments (A/B tests)** are **100% free** — test `phone-01` & title emphasis ("Muslim productivity & daily planner" vs "Calm prayer-centered living") on `ar` and `en-US`.
