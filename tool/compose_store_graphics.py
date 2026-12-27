#!/usr/bin/env python3
"""
Compose Google Play Store graphics (1080x1920 screenshots + 1024x500 feature graphics)
and sync optimized 390x844 raw screenshots to site/assets/screenshots/<lang>/
for all 6 supported locales: ar, en, id, tr, fr, ur.

Uses headless Google Chrome for pixel-perfect Arabic/Urdu shaping, CSS gradients,
layered phone shadows, and crisp ThmanyahSans typography.

Usage:
    python3 tool/compose_store_graphics.py
"""
from __future__ import annotations

import os
import shutil
import subprocess
import tempfile
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
RAW_DIR = ROOT / "google play" / "store-listing" / "raw"
LISTING_DIR = ROOT / "google play" / "store-listing"
SITE_SHOTS_DIR = ROOT / "site" / "assets" / "screenshots"
FONT_DIR = ROOT / "assets" / "fonts"
ICON_PATH = ROOT / "assets" / "app_icon.png"

CHROME = shutil.which("google-chrome") or shutil.which("chromium") or shutil.which("chromium-browser")
if not CHROME:
    raise SystemExit("ERROR: google-chrome / chromium is required.")

# Prayer-phase palette progression (light airy backdrop + accent)
THEMES = [
    {"id": "01", "accent": "#0F9D76", "c1": "#DFF5EE", "c2": "#F4FBF8", "pill_bg": "rgba(15,157,118,0.12)"},   # Fajr
    {"id": "02", "accent": "#C97A12", "c1": "#FDF0D8", "c2": "#FFFBF3", "pill_bg": "rgba(217,138,26,0.14)"},   # Dhuhr
    {"id": "03", "accent": "#B8532A", "c1": "#FCE6DB", "c2": "#FFF7F3", "pill_bg": "rgba(201,100,59,0.13)"},   # Asr
    {"id": "04", "accent": "#A63452", "c1": "#FAE2E8", "c2": "#FFF6F8", "pill_bg": "rgba(184,66,94,0.12)"},    # Maghrib
    {"id": "05", "accent": "#3D55C6", "c1": "#E3E8FC", "c2": "#F5F7FF", "pill_bg": "rgba(79,103,216,0.12)"},   # Isha
    {"id": "06", "accent": "#0F3D2E", "c1": "#DCEAE4", "c2": "#F3F8F6", "pill_bg": "rgba(15,61,46,0.11)"},     # Settings
]

COPY = {
    "ar": {
        "dir": "rtl",
        "brand": "الرباط",
        "feature_title": "يومك، على إيقاع الصلاة",
        "feature_sub": "مهام · مشاريع · تركيز عميق · ذكاء محلي — مجاني وبلا إعلانات",
        "feature_badge": "مجاني 100% · بلا إعلانات",
        "screens": [
            ("اليوم والصلوات", "يومك، على إيقاع الصلاة", "مهامك وعاداتك بين الصلوات الخمس"),
            ("المشاريع والقوالب", "مشاريعك مرتّبة بهدوء", "قوالب جاهزة ومشاركة عبر QR و .ribat"),
            ("التركيز العميق", "احفظ لوقتك هيبته", "مؤقت تركيز يستمر حتى الأذان القادم"),
            ("التأملات", "مساحتك الخاصة للطمأنينة", "تأملات يومية ومشاركة ببطاقات أنيقة"),
            ("الإحصاءات", "شاهد ثباتك يتنامى", "سلاسل الالتزام وتحليل أوقاتك المثمرة"),
            ("الإعدادات والخصوصية", "خصوصيتك أمانة كاملة", "تخزين محلي، قفل بصمة، و6 لغات"),
        ],
    },
    "en": {
        "dir": "ltr",
        "brand": "Al-Ribat",
        "feature_title": "Your day, in rhythm with prayer",
        "feature_sub": "Tasks · Projects · Calm Focus · On-Device AI — Free & Ad-Free",
        "feature_badge": "100% Free · No Ads",
        "screens": [
            ("Today & Prayers", "Your day, in rhythm with prayer", "Habits and tasks between the five prayers"),
            ("Projects & Templates", "Calm workspaces for big goals", "Ready templates with QR & .ribat sharing"),
            ("Deep Focus", "Protect your focus time", "Calm timer running until the next Adhan"),
            ("Reflections", "A quiet space to reflect", "Daily journal with shareable PNG cards"),
            ("Statistics", "Watch your consistency grow", "Streaks and insights across every window"),
            ("Settings & Privacy", "Your data stays yours", "Local-first, biometric lock & 6 languages"),
        ],
    },
    "id": {
        "dir": "ltr",
        "brand": "Al-Ribat",
        "feature_title": "Harimu, selaras dengan sholat",
        "feature_sub": "Tugas · Proyek · Fokus Tenang · AI Lokal — Gratis Tanpa Iklan",
        "feature_badge": "100% Gratis · Tanpa Iklan",
        "screens": [
            ("Hari & Sholat", "Harimu, selaras dengan sholat", "Kebiasaan & tugas di antara lima waktu"),
            ("Proyek & Template", "Ruang kerja tenang & rapi", "Template siap pakai dan berbagi via QR"),
            ("Fokus Mendalam", "Jaga waktu fokusmu", "Timer tenang hingga waktu adzan berikutnya"),
            ("Refleksi", "Ruang sunyi untuk bersyukur", "Catatan harian dengan kartu estetik"),
            ("Statistik", "Lihat istiqomahmu bertumbuh", "Rangkaian kebiasaan & waktu paling produktif"),
            ("Pengaturan & Privasi", "Privasimu aman di perangkat", "Simpan lokal, kunci biometrik & 6 bahasa"),
        ],
    },
    "tr": {
        "dir": "ltr",
        "brand": "El-Ribat",
        "feature_title": "Günün, namaz ritmiyle akışta",
        "feature_sub": "Görevler · Projeler · Derin Odak · Yerel AI — Ücretsiz & Reklamsız",
        "feature_badge": "%100 Ücretsiz · Reklamsız",
        "screens": [
            ("Bugün & Namaz", "Günün, namaz ritmiyle", "Beş vakit arasında alışkanlıklar ve görevler"),
            ("Projeler & Şablonlar", "Hedeflerin için sakin düzen", "Hazır şablonlar ve QR ile kolay paylaşım"),
            ("Derin Odak", "Odak vaktini koru", "Bir sonraki ezana kadar çalışan sayaç"),
            ("Tefekkürler", "Kendinle baş başa bir alan", "Günlük notlar ve şık paylaşım kartları"),
            ("İstatistikler", "İstikrarının büyüdüğünü gör", "Seriler ve en verimli vakit analizleri"),
            ("Ayarlar & Gizlilik", "Verilerin yalnızca sende", "Yerel kayıt, biyometrik kilit ve 6 dil"),
        ],
    },
    "fr": {
        "dir": "ltr",
        "brand": "Al-Ribat",
        "feature_title": "Votre journée au rythme de la prière",
        "feature_sub": "Tâches · Projets · Focus Calme · IA Locale — Gratuit & Sans Pub",
        "feature_badge": "100 % Gratuit · Sans Pub",
        "screens": [
            ("Aujourd'hui & Prières", "Au rythme des cinq prières", "Habitudes et tâches entre chaque prière"),
            ("Projets & Modèles", "Des espaces clairs et sereins", "Modèles prêts et partage via QR"),
            ("Focus Profond", "Protégez votre attention", "Minuteur calme jusqu'au prochain Adhan"),
            ("Réflexions", "Un espace apaisant pour écrire", "Journal quotidien et cartes à partager"),
            ("Statistiques", "Suivez votre constance", "Séries et moments les plus productifs"),
            ("Réglages & Confidentialité", "Vos données restent à vous", "Stockage local, biométrie et 6 langues"),
        ],
    },
    "ur": {
        "dir": "rtl",
        "brand": "الرباط",
        "feature_title": "آپ کا دن، نماز کی ترتیب کے ساتھ",
        "feature_sub": "کام · منصوبے · پرسکون توجہ · مقامی اے آئی — مفت اور اشتہارات سے پاک",
        "feature_badge": "100% مفت · بلا اشتہارات",
        "screens": [
            ("آج اور نمازیں", "آپ کا دن، نماز کے ساتھ", "پانچ نمازوں کے درمیان عادات اور کام"),
            ("منصوبے اور سانچے", "بڑے اہداف کا پرسکون نظام", "تیار سانچے اور کیو آر کے ذریعے اشتراک"),
            ("گہری توجہ", "اپنے وقت کی حفاظت کریں", "اگلی اذان تک چلنے والا پرسکون ٹائمر"),
            ("تأملات", "اپنے خیالات کی پرسکون جگہ", "روزانہ کی تحریریں اور خوبصورت کارڈز"),
            ("اعداد و شمار", "اپنی استقامت بڑھتی دیکھیں", "مسلسل عادات اور بہترین اوقات کا جائزہ"),
            ("ترتیبات اور رازداری", "آپ کا ڈیٹا صرف آپ کا", "مقامی محفوظ ڈیٹا، فنگر پرنٹ اور 6 زبانیں"),
        ],
    },
}

FONT_CSS = f"""
@font-face {{
  font-family: 'ThmanyahSans';
  src: url('file://{FONT_DIR / "thmanyahsans-Regular.otf"}') format('opentype');
  font-weight: 400;
}}
@font-face {{
  font-family: 'ThmanyahSans';
  src: url('file://{FONT_DIR / "thmanyahsans-Medium.otf"}') format('opentype');
  font-weight: 500;
}}
@font-face {{
  font-family: 'ThmanyahSans';
  src: url('file://{FONT_DIR / "thmanyahsans-Bold.otf"}') format('opentype');
  font-weight: 700;
}}
@font-face {{
  font-family: 'ThmanyahSans';
  src: url('file://{FONT_DIR / "thmanyahsans-Black.otf"}') format('opentype');
  font-weight: 900;
}}
@font-face {{
  font-family: 'IBMPlexSansArabic';
  src: url('file://{FONT_DIR / "IBMPlexSansArabic-Regular.ttf"}') format('truetype');
  font-weight: 400;
}}
@font-face {{
  font-family: 'IBMPlexSansArabic';
  src: url('file://{FONT_DIR / "IBMPlexSansArabic-SemiBold.ttf"}') format('truetype');
  font-weight: 600;
}}
@font-face {{
  font-family: 'IBMPlexSansArabic';
  src: url('file://{FONT_DIR / "IBMPlexSansArabic-Bold.ttf"}') format('truetype');
  font-weight: 700;
}}
@font-face {{
  font-family: 'NotoSansArabic';
  src: url('file:///usr/share/fonts/truetype/noto/NotoSansArabic-Regular.ttf') format('truetype');
  font-weight: 400;
}}
@font-face {{
  font-family: 'NotoSansArabic';
  src: url('file:///usr/share/fonts/truetype/noto/NotoSansArabic-Bold.ttf') format('truetype');
  font-weight: 700;
}}
"""


def _font_rules(lang: str) -> tuple[str, str, str, str]:
    if lang == "ur":
        return (
            "'IBMPlexSansArabic', 'NotoSansArabic', system-ui, sans-serif",
            "normal",
            "1.48",
            "1.70",
        )
    return (
        "'ThmanyahSans', system-ui, sans-serif",
        '"swsh" 1, "salt" 1, "calt" 1, "liga" 1',
        "1.24",
        "1.45",
    )


def render_html_to_png(html: str, out_png: Path, width: int, height: int, tmp_dir: Path) -> None:
    html_file = tmp_dir / f"{out_png.stem}_{width}x{height}.html"
    tmp_png = tmp_dir / f"{out_png.stem}_{width}x{height}.png"
    html_file.write_text(html, encoding="utf-8")

    cmd = [
        CHROME,
        "--headless=new",
        "--disable-gpu",
        "--no-sandbox",
        "--hide-scrollbars",
        f"--window-size={width},{height}",
        "--force-device-scale-factor=1",
        f"--screenshot={tmp_png}",
        f"file://{html_file}",
    ]
    subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

    # Convert to opaque RGB PNG (Google Play requirement: zero alpha channel)
    out_png.parent.mkdir(parents=True, exist_ok=True)
    im = Image.open(tmp_png).convert("RGB")
    if im.size != (width, height):
        im = im.crop((0, 0, width, height))
    im.save(out_png, format="PNG", optimize=True)


def build_phone_html(lang: str, idx: int, raw_png: Path) -> str:
    meta = COPY[lang]
    theme = THEMES[idx]
    badge, title, sub = meta["screens"][idx]
    is_rtl = meta["dir"] == "rtl"
    title_size = "68px" if is_rtl else ("58px" if len(title) > 26 else "64px")
    fam, feats, lh_h1, lh_sub = _font_rules(lang)
    if lang == "ur":
        title_size = "62px"

    return f"""<!DOCTYPE html>
<html lang="{lang}" dir="{meta['dir']}">
<head>
<meta charset="utf-8" />
<style>
{FONT_CSS}
* {{ box-sizing: border-box; margin: 0; padding: 0; }}
html, body {{
  width: 1080px;
  height: 1920px;
  overflow: hidden;
  font-family: {fam};
  font-feature-settings: {feats};
  background: radial-gradient(980px 720px at 50% 0%, {theme['c1']} 0%, {theme['c2']} 55%, #FFFFFF 100%);
  color: #111D18;
}}
.canvas {{
  position: relative;
  width: 1080px;
  height: 1920px;
  display: flex;
  flex-direction: column;
  align-items: center;
  padding-top: 92px;
}}
.glow {{
  position: absolute;
  width: 780px;
  height: 780px;
  border-radius: 50%;
  background: {theme['accent']};
  opacity: 0.08;
  filter: blur(110px);
  top: 420px;
  left: 50%;
  transform: translateX(-50%);
  pointer-events: none;
}}
.badge {{
  display: inline-flex;
  align-items: center;
  gap: 12px;
  background: rgba(255,255,255,0.88);
  border: 1.5px solid rgba(17,29,24,0.06);
  box-shadow: 0 8px 24px rgba(17,29,24,0.06);
  padding: 13px 28px;
  border-radius: 999px;
  font-size: 27px;
  font-weight: 700;
  color: {theme['accent']};
  margin-bottom: 30px;
  z-index: 2;
}}
.dot {{
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background: {theme['accent']};
}}
h1 {{
  font-size: {title_size};
  font-weight: 900;
  font-feature-settings: {feats};
  line-height: {lh_h1};
  letter-spacing: -0.02em;
  text-align: center;
  max-width: 940px;
  margin-bottom: 18px;
  z-index: 2;
  color: #0E1F19;
}}
.sub {{
  font-size: 31px;
  font-weight: 500;
  line-height: {lh_sub};
  color: #465B53;
  text-align: center;
  max-width: 860px;
  margin-bottom: 54px;
  z-index: 2;
}}
.phone-wrap {{
  position: relative;
  z-index: 2;
  width: 716px;
  height: 1520px;
  padding: 16px;
  border-radius: 72px;
  background: linear-gradient(155deg, #27342F 0%, #101815 45%, #1D2824 100%);
  box-shadow:
    0 50px 100px rgba(14, 31, 25, 0.24),
    0 18px 36px rgba(14, 31, 25, 0.14),
    inset 0 0 0 2px rgba(255,255,255,0.16);
}}
.screen {{
  width: 100%;
  height: 100%;
  border-radius: 58px;
  overflow: hidden;
  background: #F6F7F6;
}}
.screen img {{
  width: 100%;
  height: auto;
  display: block;
}}
</style>
</head>
<body>
  <div class="canvas">
    <div class="glow"></div>
    <div class="badge"><span class="dot"></span><span>{badge}</span></div>
    <h1>{title}</h1>
    <p class="sub">{sub}</p>
    <div class="phone-wrap">
      <div class="screen">
        <img src="file://{raw_png}" alt="" />
      </div>
    </div>
  </div>
</body>
</html>"""


def build_feature_html(lang: str, raw_home_png: Path, raw_focus_png: Path) -> str:
    meta = COPY[lang]
    is_rtl = meta["dir"] == "rtl"
    align = "right" if is_rtl else "left"
    phones_side = "left: -10px;" if is_rtl else "right: -10px;"
    copy_side = "right: 62px;" if is_rtl else "left: 62px;"
    p1_pos = "left: 24px; top: 72px; transform: rotate(-5deg);" if is_rtl else "right: 24px; top: 72px; transform: rotate(5deg);"
    p2_pos = "left: 196px; top: 118px; transform: rotate(4deg); opacity: 0.94;" if is_rtl else "right: 196px; top: 118px; transform: rotate(-4deg); opacity: 0.94;"
    fam, feats, lh_h1, lh_sub = _font_rules(lang)

    return f"""<!DOCTYPE html>
<html lang="{lang}" dir="{meta['dir']}">
<head>
<meta charset="utf-8" />
<style>
{FONT_CSS}
  * {{ box-sizing: border-box; margin: 0; padding: 0; }}
  ::-webkit-scrollbar {{ display: none; width: 0; height: 0; }}
  html, body {{
    width: 1024px;
    height: 500px;
    overflow: hidden;
    position: relative;
    font-family: {fam};
    font-feature-settings: {feats};
    background: linear-gradient(125deg, #0D3A2D 0%, #0F5A45 48%, #0E2B22 100%);
    color: #FFFFFF;
  }}
.bg-glow {{
  position: absolute;
  width: 520px;
  height: 520px;
  border-radius: 50%;
  background: #2FD0A1;
  opacity: 0.16;
  filter: blur(95px);
  top: -120px;
  {"left: 120px;" if is_rtl else "right: 120px;"}
}}
.stage {{
  position: fixed;
  inset: 0;
  width: 1024px;
  height: 500px;
  overflow: hidden;
  background: linear-gradient(125deg, #0D3A2D 0%, #0F5A45 48%, #0E2B22 100%);
}}
.copy {{
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  {copy_side}
  width: 510px;
  text-align: {align};
  z-index: 3;
}}
.brand-row {{
  display: inline-flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 18px;
}}
.brand-row img {{
  width: 48px;
  height: 48px;
  border-radius: 13px;
  box-shadow: 0 8px 20px rgba(0,0,0,0.28);
}}
.brand-name {{
  font-size: 28px;
  font-weight: 800;
  color: #F6E9C8;
}}
h1 {{
  font-size: {"42px" if lang == "ur" else ("44px" if is_rtl else "39px")};
  font-weight: 900;
  font-feature-settings: {feats};
  line-height: {lh_h1};
  margin-bottom: 14px;
  color: #FFFFFF;
}}
.sub {{
  font-size: 18px;
  font-weight: 500;
  line-height: {lh_sub};
  color: rgba(255,255,255,0.82);
  margin-bottom: 22px;
}}
.pill {{
  display: inline-block;
  padding: 8px 18px;
  border-radius: 999px;
  background: rgba(250, 234, 204, 0.16);
  border: 1px solid rgba(250, 234, 204, 0.34);
  font-size: 15px;
  font-weight: 700;
  color: #FAEACC;
}}
.phones {{
  position: absolute;
  top: 0;
  bottom: 0;
  width: 460px;
  {phones_side}
  z-index: 2;
}}
.mini-phone {{
  position: absolute;
  width: 214px;
  padding: 6px;
  border-radius: 30px;
  background: #101A16;
  box-shadow: 0 28px 58px rgba(0,0,0,0.42), inset 0 0 0 1px rgba(255,255,255,0.16);
}}
.mini-phone img {{
  width: 100%;
  border-radius: 24px;
  display: block;
}}
</style>
</head>
<body>
  <div class="stage">
  <div class="bg-glow"></div>
  <div class="copy">
    <div class="brand-row">
      <img src="file://{ICON_PATH}" alt="" />
      <span class="brand-name">{meta['brand']}</span>
    </div>
    <h1>{meta['feature_title']}</h1>
    <p class="sub">{meta['feature_sub']}</p>
    <span class="pill">{meta['feature_badge']}</span>
  </div>
  <div class="phones">
    <div class="mini-phone" style="{p2_pos}">
      <img src="file://{raw_focus_png}" alt="" />
    </div>
    <div class="mini-phone" style="{p1_pos}">
      <img src="file://{raw_home_png}" alt="" />
    </div>
  </div>
  </div>
</body>
</html>"""


def build_tablet_html(lang: str, idx: int, raw_png: Path, variant: str) -> str:
    meta = COPY[lang]
    theme = THEMES[idx]
    badge, title, sub = meta["screens"][idx]
    is_rtl = meta["dir"] == "rtl"
    fam, feats, lh_h1, lh_sub = _font_rules(lang)
    is_landscape = variant == "tablet10"
    w, h = (1920, 1200) if is_landscape else (1200, 1920)
    frame_w = 1520 if is_landscape else 930
    title_size = ("56px" if is_rtl else "50px") if is_landscape else ("66px" if is_rtl else "58px")
    sub_size = "24px" if is_landscape else "28px"

    return f"""<!DOCTYPE html>
<html lang="{lang}" dir="{meta['dir']}">
<head>
<meta charset="utf-8" />
<style>
{FONT_CSS}
* {{ box-sizing: border-box; margin: 0; padding: 0; }}
html, body {{
  width: {w}px;
  height: {h}px;
  overflow: hidden;
  font-family: {fam};
  font-feature-settings: {feats};
  background: radial-gradient(1200px 800px at 50% 0%, {theme['c1']} 0%, {theme['c2']} 58%, #FFFFFF 100%);
  color: #111D18;
}}
.canvas {{
  width: {w}px;
  height: {h}px;
  display: flex;
  flex-direction: column;
  align-items: center;
  padding-top: {"50px" if is_landscape else "84px"};
}}
.badge {{
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 9px 22px;
  border-radius: 999px;
  background: {theme['pill_bg']};
  color: {theme['accent']};
  font-size: {"20px" if is_landscape else "23px"};
  font-weight: 800;
  margin-bottom: 14px;
}}
.dot {{
  width: 9px;
  height: 9px;
  border-radius: 50%;
  background: {theme['accent']};
}}
h1 {{
  font-size: {title_size};
  font-weight: 900;
  font-feature-settings: {feats};
  line-height: {lh_h1};
  text-align: center;
  margin-bottom: 8px;
  padding: 0 60px;
}}
.sub {{
  font-size: {sub_size};
  font-weight: 500;
  line-height: {lh_sub};
  color: rgba(17, 29, 24, 0.66);
  text-align: center;
  margin-bottom: {"28px" if is_landscape else "44px"};
  padding: 0 64px;
}}
.tablet-frame {{
  width: {frame_w}px;
  padding: {"14px" if is_landscape else "16px"};
  border-radius: {"36px" if is_landscape else "42px"};
  background: linear-gradient(160deg, #1E2C27 0%, #0E1613 100%);
  box-shadow: 0 36px 80px rgba(15, 29, 24, 0.24), 0 8px 20px rgba(15, 29, 24, 0.12), inset 0 0 0 1px rgba(255,255,255,0.16);
}}
.tablet-frame img {{
  width: 100%;
  display: block;
  border-radius: {"24px" if is_landscape else "28px"};
}}
</style>
</head>
<body>
  <div class="canvas">
    <div class="badge"><span class="dot"></span>{badge}</div>
    <h1>{title}</h1>
    <p class="sub">{sub}</p>
    <div class="tablet-frame">
      <img src="file://{raw_png}" alt="" />
    </div>
  </div>
</body>
</html>"""


def main() -> None:
    if not RAW_DIR.exists():
        raise SystemExit(f"ERROR: Raw screenshots not found at {RAW_DIR}. Run flutter test tool/store_screenshots_test.dart first.")

    only_tablet = os.environ.get("ONLY_TABLET", "").strip()

    with tempfile.TemporaryDirectory(prefix="ribat_store_") as td:
        tmp = Path(td)
        for lang in COPY:
            if not only_tablet:
                lang_raw = RAW_DIR / lang
                if not lang_raw.exists():
                    print(f"SKIP {lang} (missing {lang_raw})")
                    continue

                out_shots = LISTING_DIR / f"screenshots-{lang}"
                out_gfx = LISTING_DIR / f"graphics-{lang}"
                site_lang = SITE_SHOTS_DIR / lang
                out_shots.mkdir(parents=True, exist_ok=True)
                out_gfx.mkdir(parents=True, exist_ok=True)
                site_lang.mkdir(parents=True, exist_ok=True)

                print(f"Composing locale: {lang}...")
                for i in range(6):
                    num = f"{i + 1:02d}"
                    raw_png = lang_raw / f"phone-{num}.png"
                    if not raw_png.exists():
                        raise SystemExit(f"Missing {raw_png}")

                    # 1. Website screenshot (390x844 crisp PNG)
                    im = Image.open(raw_png).convert("RGB").resize((390, 844), Image.Resampling.LANCZOS)
                    im.save(site_lang / f"phone-{num}.png", format="PNG", optimize=True)

                    # 2. Google Play 1080x1920 store screenshot
                    html = build_phone_html(lang, i, raw_png)
                    render_html_to_png(html, out_shots / f"phone-{num}.png", 1080, 1920, tmp)

                # 3. Google Play 1024x500 Feature Graphic
                fg_html = build_feature_html(lang, lang_raw / "phone-01.png", lang_raw / "phone-03.png")
                render_html_to_png(fg_html, out_gfx / "feature-graphic-1024x500.png", 1024, 500, tmp)

                # Keep legacy Arabic paths in sync for backwards compatibility
                if lang == "ar":
                    legacy_shots = LISTING_DIR / "screenshots"
                    legacy_gfx = LISTING_DIR / "graphics"
                    legacy_shots.mkdir(parents=True, exist_ok=True)
                    for i in range(6):
                        num = f"{i + 1:02d}"
                        shutil.copy2(out_shots / f"phone-{num}.png", legacy_shots / f"phone-{num}.png")
                        shutil.copy2(site_lang / f"phone-{num}.png", ROOT / "site" / "assets" / f"phone-{num}.png")
                    shutil.copy2(out_gfx / "feature-graphic-1024x500.png", legacy_gfx / "feature-graphic-1024x500.png")
                    shutil.copy2(out_gfx / "feature-graphic-1024x500.png", ROOT / "site" / "assets" / "og-ar.png")

                print(f"  OK {lang}: 6 store shots + feature graphic + 6 website shots")

            # Tablet variants (composed whenever raw/tablet7-<lang> or raw/tablet10-<lang> exist)
            for variant, size in [("tablet7", (1200, 1920)), ("tablet10", (1920, 1200))]:
                if only_tablet and only_tablet != variant:
                    continue
                t_raw = RAW_DIR / f"{variant}-{lang}"
                if not t_raw.exists():
                    continue
                out_t = LISTING_DIR / f"screenshots-{variant}-{lang}"
                out_t.mkdir(parents=True, exist_ok=True)
                print(f"Composing {variant} for locale: {lang}...")
                for i in range(6):
                    num = f"{i + 1:02d}"
                    raw_png = t_raw / f"{variant}-{num}.png"
                    if not raw_png.exists():
                        continue
                    html = build_tablet_html(lang, i, raw_png, variant)
                    render_html_to_png(html, out_t / f"{variant}-{num}.png", size[0], size[1], tmp)
                print(f"  OK {lang} {variant}: 6 tablet shots ({size[0]}x{size[1]})")

    print("ALL DONE!")


if __name__ == "__main__":
    main()
