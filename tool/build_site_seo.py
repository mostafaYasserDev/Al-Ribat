#!/usr/bin/env python3
"""Static multilingual SEO & GEO site builder for Al-Ribat (https://al-ribat.pages.dev).

Single source of truth: `site/i18n.js` (read via Node.js so zero copy drift).
Generates:
  - 6 pre-rendered, crawlable HTML pages:
      site/index.html      (ar, canonical /)
      site/en/index.html   (en, canonical /en/)
      site/id/index.html   (id, canonical /id/)
      site/tr/index.html   (tr, canonical /tr/)
      site/fr/index.html   (fr, canonical /fr/)
      site/ur/index.html   (ur, canonical /ur/)
  - Localized Open Graph images: site/assets/og-{ar,en,id,tr,fr,ur}.png
  - site/sitemap.xml (with full xhtml:link hreflang alternates)
  - site/robots.txt (welcoming search & AI crawlers)
  - site/manifest.json
  - site/_headers (Cloudflare Pages security, cache, and UTF-8 headers)
  - site/llms.txt & site/llms-full.txt (GEO for AI search engines)

Usage:
  python3 tool/build_site_seo.py
"""

from __future__ import annotations

import datetime as dt
import html
import json
import shutil
import subprocess
from pathlib import Path
from typing import Dict, List

ROOT = Path(__file__).resolve().parent.parent
SITE = ROOT / "site"
GRAPHICS_ROOT = ROOT / "google play" / "store-listing"

BASE_URL = "https://al-ribat.pages.dev"
PLAY_URL = "https://play.google.com/store/apps/details?id=com.mostafayasser.alribat.app"

LANGS = ["ar", "en", "id", "tr", "fr", "ur"]
RTL_LANGS = {"ar", "ur"}
LANG_LABELS = {
    "ar": ("العربية", "AR"),
    "en": ("English", "EN"),
    "id": ("Bahasa", "ID"),
    "tr": ("Türkçe", "TR"),
    "fr": ("Français", "FR"),
    "ur": ("اردو", "UR"),
}
OG_LOCALES = {
    "ar": "ar_AR",
    "en": "en_US",
    "id": "id_ID",
    "tr": "tr_TR",
    "fr": "fr_FR",
    "ur": "ur_PK",
}


def load_i18n() -> Dict[str, Dict[str, str]]:
    js_path = SITE / "i18n.js"
    node_script = (
        "const fs = require('fs'); const vm = require('vm');"
        "const ctx = { window: {}, document: { documentElement: { getAttribute: () => null, lang: 'ar' }, "
        "getElementById: () => null, querySelectorAll: () => [], addEventListener: () => {} }, "
        "navigator: { language: 'ar' }, localStorage: { getItem: () => null, setItem: () => {} } };"
        f"vm.runInNewContext(fs.readFileSync({json.dumps(str(js_path))}, 'utf8'), ctx);"
        "process.stdout.write(JSON.stringify(ctx.window.__RIBAT_I18N));"
    )
    out = subprocess.check_output(["node", "-e", node_script], text=True)
    return json.loads(out)


def page_url(lang: str) -> str:
    return f"{BASE_URL}/" if lang == "ar" else f"{BASE_URL}/{lang}/"


def page_path(lang: str) -> str:
    return "/" if lang == "ar" else f"/{lang}/"


def sync_og_images() -> None:
    assets_dir = SITE / "assets"
    assets_dir.mkdir(parents=True, exist_ok=True)
    for lang in LANGS:
        src = GRAPHICS_ROOT / f"graphics-{lang}" / "feature-graphic-1024x500.png"
        dst = assets_dir / f"og-{lang}.png"
        if src.is_file():
            shutil.copy2(src, dst)


def build_hreflang_tags() -> str:
    lines: List[str] = []
    for code in LANGS:
        lines.append(f'  <link rel="alternate" hreflang="{code}" href="{page_url(code)}" />')
    lines.append(f'  <link rel="alternate" hreflang="x-default" href="{BASE_URL}/" />')
    return "\n".join(lines)


def build_og_locale_alternates(lang: str) -> str:
    return "\n".join(
        f'  <meta property="og:locale:alternate" content="{OG_LOCALES[code]}" />'
        for code in LANGS
        if code != lang
    )


def build_lang_menu(current: str) -> str:
    items: List[str] = []
    for code in LANGS:
        name, tag = LANG_LABELS[code]
        cls = "lang-opt active" if code == current else "lang-opt"
        items.append(
            f'            <a class="{cls}" data-lang="{code}" href="{page_path(code)}" '
            f'hreflang="{code}" role="menuitem"><span>{name}</span><span>{tag}</span></a>'
        )
    return "\n".join(items)


def build_faq_html(d: Dict[str, str]) -> str:
    items: List[str] = []
    for i in range(1, 7):
        q = html.escape(d[f"faqQ{i}"])
        a = html.escape(d[f"faqA{i}"])
        open_attr = " open" if i == 1 else ""
        items.append(
            f'          <details class="faq-item"{open_attr}>\n'
            f'            <summary data-i18n="faqQ{i}">{q}</summary>\n'
            f'            <p data-i18n="faqA{i}">{a}</p>\n'
            f"          </details>"
        )
    return "\n".join(items)


def build_json_ld(lang: str, d: Dict[str, str]) -> str:
    faq_entities = [
        {
            "@type": "Question",
            "name": d[f"faqQ{i}"],
            "acceptedAnswer": {
                "@type": "Answer",
                "text": d[f"faqA{i}"],
            },
        }
        for i in range(1, 7)
    ]

    graph = {
        "@context": "https://schema.org",
        "@graph": [
            {
                "@type": "SoftwareApplication",
                "@id": f"{BASE_URL}/#app",
                "name": "Al-Ribat" if lang != "ar" and lang != "ur" else "الرباط",
                "alternateName": ["Al-Ribat", "الرباط", "El-Ribat"],
                "operatingSystem": "Android 7.0+",
                "applicationCategory": "LifestyleApplication",
                "applicationSubCategory": "Productivity",
                "inLanguage": LANGS,
                "url": page_url(lang),
                "downloadUrl": PLAY_URL,
                "installUrl": PLAY_URL,
                "softwareVersion": "2.3",
                "isAccessibleForFree": True,
                "offers": {
                    "@type": "Offer",
                    "price": "0",
                    "priceCurrency": "USD",
                },
                "image": f"{BASE_URL}/assets/og-{lang}.png",
                "screenshot": [
                    f"{BASE_URL}/assets/screenshots/{lang}/phone-0{n}.png"
                    for n in range(1, 7)
                ],
                "description": d["seoDesc"],
                "author": {
                    "@type": "Person",
                    "name": "Mostafa Yasser",
                    "url": "https://mostafayasser.online",
                },
                "publisher": {
                    "@type": "Organization",
                    "@id": f"{BASE_URL}/#org",
                    "name": "Al-Ribat",
                    "url": f"{BASE_URL}/",
                    "logo": f"{BASE_URL}/assets/icon-512.png",
                },
                "featureList": [
                    "Prayer-centered daily windows between the 5 daily prayers",
                    "10 native Android home-screen widgets",
                    "Deep focus timer until next Adhan (runs in background)",
                    "Habits, streaks, measurable goals, and project workspaces",
                    "Project sharing via .ribat files and QR codes",
                    "Daily reflections & PNG share card studio",
                    "On-device offline AI assistant (RibatAI — Qwen GGUF)",
                    "Offline-first Hive storage, PIN (PBKDF2) & biometric lock, no AD_ID",
                ],
            },
            {
                "@type": "WebSite",
                "@id": f"{BASE_URL}/#website",
                "url": f"{BASE_URL}/",
                "name": "Al-Ribat",
                "inLanguage": lang,
                "publisher": {"@id": f"{BASE_URL}/#org"},
            },
            {
                "@type": "FAQPage",
                "@id": f"{page_url(lang)}#faq",
                "inLanguage": lang,
                "mainEntity": faq_entities,
            },
        ],
    }
    return json.dumps(graph, ensure_ascii=False, indent=2)


def render_page(lang: str, d: Dict[str, str]) -> str:
    direction = "rtl" if lang in RTL_LANGS else "ltr"
    label = LANG_LABELS[lang][0]
    url = page_url(lang)
    og_img = f"{BASE_URL}/assets/og-{lang}.png"
    e = html.escape

    return f"""<!DOCTYPE html>
<html lang="{lang}" dir="{direction}" data-static-lang="{lang}" data-theme="light" data-phase="fajr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>{e(d["pageTitle"])}</title>
  <meta name="description" content="{e(d["seoDesc"])}" />
  <meta name="keywords" content="{e(d["seoKeywords"])}" />
  <meta name="robots" content="index,follow,max-image-preview:large,max-snippet:-1" />
  <meta name="google-site-verification" content="tuU6MXOhQJJcqXo4Chg5-olxv25U5EgZByhxV1c2CJs" />
  <meta name="theme-color" content="#0f9d76" />
  <meta name="author" content="Mostafa Yasser" />
  <link rel="canonical" href="{url}" />
{build_hreflang_tags()}
  <link rel="manifest" href="/manifest.json" />
  <meta property="og:type" content="website" />
  <meta property="og:site_name" content="Al-Ribat" />
  <meta property="og:url" content="{url}" />
  <meta property="og:locale" content="{OG_LOCALES[lang]}" />
{build_og_locale_alternates(lang)}
  <meta property="og:title" content="{e(d["pageTitle"])}" />
  <meta property="og:description" content="{e(d["seoDesc"])}" />
  <meta property="og:image" content="{og_img}" />
  <meta property="og:image:width" content="1024" />
  <meta property="og:image:height" content="500" />
  <meta name="twitter:card" content="summary_large_image" />
  <meta name="twitter:title" content="{e(d["pageTitle"])}" />
  <meta name="twitter:description" content="{e(d["seoDesc"])}" />
  <meta name="twitter:image" content="{og_img}" />
  <link rel="icon" type="image/png" href="/assets/icon-512.png" />
  <link rel="apple-touch-icon" href="/assets/icon-512.png" />
  <link rel="preload" href="/assets/fonts/thmanyahsans-Regular.otf" as="font" type="font/otf" crossorigin />
  <link rel="preload" href="/assets/fonts/thmanyahsans-Bold.otf" as="font" type="font/otf" crossorigin />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans+Arabic:wght@400;500;600;700&family=Noto+Sans+Arabic:wght@400;500;600;700&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="/styles.css" />
  <script type="application/ld+json">
{build_json_ld(lang, d)}
  </script>
</head>
<body>
  <div class="ambient" aria-hidden="true">
    <div class="ambient-blob blob-1"></div>
    <div class="ambient-blob blob-2"></div>
  </div>

  <div class="nav-wrap">
    <header class="navbar">
      <a href="{page_path(lang)}" class="brand">
        <img src="/assets/icon-512.png" alt="{e(d["brand"])}" width="32" height="32" />
        <span class="swash" data-i18n="brand">{e(d["brand"])}</span>
      </a>

      <nav class="nav-links" aria-label="Main navigation">
        <a href="#features" data-i18n="navFeatures">{e(d["navFeatures"])}</a>
        <a href="#showcase" data-i18n="navShowcase">{e(d["navShowcase"])}</a>
        <a href="#faq" data-i18n="navFaq">{e(d["navFaq"])}</a>
        <a href="#download" data-i18n="navDownload">{e(d["navDownload"])}</a>
        <a href="#support" data-i18n="navSupport">{e(d["navSupport"])}</a>
      </nav>

      <div class="nav-actions">
        <div class="lang-wrap">
          <button type="button" class="icon-btn" id="lang-btn" aria-haspopup="true" aria-expanded="false">
            <span id="lang-current-label">{label}</span>
          </button>
          <div class="lang-menu" id="lang-dropdown" role="menu">
{build_lang_menu(lang)}
          </div>
        </div>
        <button type="button" class="icon-btn" id="theme-btn" aria-label="Theme">🌙</button>
      </div>
    </header>
  </div>

  <main>
    <!-- 1. Pure Centered Hero -->
    <section class="hero">
      <div class="container">
        <h1 class="swash">
          <span data-i18n="heroH1a">{e(d["heroH1a"])}</span>
          <span class="accent-word" data-i18n="heroH1b">{e(d["heroH1b"])}</span>
        </h1>
        <p class="hero-lead" data-i18n="heroLead">{e(d["heroLead"])}</p>

        <div class="cta-row">
          <a class="btn btn-primary" href="{PLAY_URL}" target="_blank" rel="noopener noreferrer" data-i18n="dlJoin">{e(d["dlJoin"])}</a>
          <a class="btn btn-ghost" href="#showcase" data-i18n="navShowcase">{e(d["navShowcase"])}</a>
        </div>

        <div class="phase-switcher" id="phase-switcher" role="group" aria-label="Prayer phase colors">
          <button type="button" class="phase-btn active" data-phase="fajr"><span class="phase-dot" style="background:#0f9d76"></span><span data-i18n="p0">{e(d["p0"])}</span></button>
          <button type="button" class="phase-btn" data-phase="dhuhr"><span class="phase-dot" style="background:#d98a1a"></span><span data-i18n="p1">{e(d["p1"])}</span></button>
          <button type="button" class="phase-btn" data-phase="asr"><span class="phase-dot" style="background:#c9643b"></span><span data-i18n="p2">{e(d["p2"])}</span></button>
          <button type="button" class="phase-btn" data-phase="maghrib"><span class="phase-dot" style="background:#b8425e"></span><span data-i18n="p3">{e(d["p3"])}</span></button>
          <button type="button" class="phase-btn" data-phase="isha"><span class="phase-dot" style="background:#4f67d8"></span><span data-i18n="p4">{e(d["p4"])}</span></button>
        </div>

        <div class="hero-phone-wrap reveal in">
          <div class="phone-frame">
            <img data-screen="01" src="/assets/screenshots/{lang}/phone-01.png" alt="{e(d["alt01"])}" width="390" height="844" fetchpriority="high" decoding="async" />
          </div>
        </div>
      </div>
    </section>

    <!-- 2. Calm Alternating Editorial Stories -->
    <section id="features" class="section">
      <div class="container story-list">
        <div class="story-row reveal">
          <div class="story-copy">
            <span class="story-kicker" data-i18n="s1Tag">{e(d["s1Tag"])}</span>
            <h2 class="swash" data-i18n="s1Title">{e(d["s1Title"])}</h2>
            <p data-i18n="s1Desc">{e(d["s1Desc"])}</p>
          </div>
          <div class="story-media">
            <div class="phone-frame"><img data-screen="02" src="/assets/screenshots/{lang}/phone-02.png" alt="{e(d["alt02"])}" width="390" height="844" loading="lazy" decoding="async" /></div>
          </div>
        </div>

        <div class="story-row flip reveal">
          <div class="story-copy">
            <span class="story-kicker" data-i18n="s2Tag">{e(d["s2Tag"])}</span>
            <h2 class="swash" data-i18n="s2Title">{e(d["s2Title"])}</h2>
            <p data-i18n="s2Desc">{e(d["s2Desc"])}</p>
          </div>
          <div class="story-media">
            <div class="phone-frame"><img data-screen="03" src="/assets/screenshots/{lang}/phone-03.png" alt="{e(d["alt03"])}" width="390" height="844" loading="lazy" decoding="async" /></div>
          </div>
        </div>

        <div class="story-row reveal">
          <div class="story-copy">
            <span class="story-kicker" data-i18n="s3Tag">{e(d["s3Tag"])}</span>
            <h2 class="swash" data-i18n="s3Title">{e(d["s3Title"])}</h2>
            <p data-i18n="s3Desc">{e(d["s3Desc"])}</p>
          </div>
          <div class="story-media">
            <div class="phone-frame"><img data-screen="04" src="/assets/screenshots/{lang}/phone-04.png" alt="{e(d["alt04"])}" width="390" height="844" loading="lazy" decoding="async" /></div>
          </div>
        </div>
      </div>
    </section>

    <!-- 3. Minimal Interactive Showcase -->
    <section id="showcase" class="section">
      <div class="container">
        <div class="section-head reveal">
          <h2 class="swash" data-i18n="scTitle">{e(d["scTitle"])}</h2>
          <p data-i18n="scSub">{e(d["scSub"])}</p>
        </div>

        <div class="tab-strip reveal" role="tablist">
          <button type="button" class="tab-btn active" data-screen-tab="01" data-caption-key="c0" data-i18n="t0">{e(d["t0"])}</button>
          <button type="button" class="tab-btn" data-screen-tab="02" data-caption-key="c1" data-i18n="t1">{e(d["t1"])}</button>
          <button type="button" class="tab-btn" data-screen-tab="03" data-caption-key="c2" data-i18n="t2">{e(d["t2"])}</button>
          <button type="button" class="tab-btn" data-screen-tab="04" data-caption-key="c3" data-i18n="t3">{e(d["t3"])}</button>
          <button type="button" class="tab-btn" data-screen-tab="05" data-caption-key="c4" data-i18n="t4">{e(d["t4"])}</button>
          <button type="button" class="tab-btn" data-screen-tab="06" data-caption-key="c5" data-i18n="t5">{e(d["t5"])}</button>
        </div>

        <div class="showcase-stage reveal">
          <div class="phone-frame">
            <img id="showcase-img" data-screen="01" src="/assets/screenshots/{lang}/phone-01.png" alt="{e(d["alt01"])}" width="390" height="844" loading="lazy" decoding="async" />
          </div>
          <p class="showcase-caption" id="showcase-caption" data-i18n="c0">{e(d["c0"])}</p>
        </div>
      </div>
    </section>

    <!-- 4. SEO & GEO Frequently Asked Questions -->
    <section id="faq" class="section">
      <div class="container">
        <div class="section-head reveal">
          <h2 class="swash" data-i18n="faqTitle">{e(d["faqTitle"])}</h2>
          <p data-i18n="faqSub">{e(d["faqSub"])}</p>
        </div>
        <div class="faq-list reveal">
{build_faq_html(d)}
        </div>
      </div>
    </section>

    <!-- 5. Streamlined Download Hub -->
    <section id="download" class="section">
      <div class="container">
        <div class="hub-card reveal">
          <h2 class="swash" data-i18n="dlTitle">{e(d["dlTitle"])}</h2>
          <p data-i18n="dlSub">{e(d["dlSub"])}</p>
          <div class="cta-row">
            <a class="btn btn-primary" href="{PLAY_URL}" target="_blank" rel="noopener noreferrer" data-i18n="dlJoin">{e(d["dlJoin"])}</a>
          </div>
        </div>
      </div>
    </section>

    <!-- 6. Clean Voluntary Support Section -->
    <section id="support" class="section">
      <div class="container">
        <div class="section-head reveal">
          <h2 class="swash" data-i18n="supTitle">{e(d["supTitle"])}</h2>
          <p data-i18n="supSub">{e(d["supSub"])}</p>
        </div>

        <div class="support-bento reveal">
          <article class="support-card featured">
            <div class="support-card-head">
              <div class="support-brand">
                <div class="support-icon is-patreon" aria-hidden="true">
                  <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"/>
                  </svg>
                </div>
                <div>
                  <strong>Patreon</strong>
                  <span class="support-meta" data-i18n="supTagGlobal">{e(d["supTagGlobal"])}</span>
                </div>
              </div>
              <span class="support-badge" data-i18n="supBadgeBest">{e(d["supBadgeBest"])}</span>
            </div>
            <p class="support-desc" data-i18n="supPatreonDesc">{e(d["supPatreonDesc"])}</p>
            <div class="support-featured-foot">
              <div class="support-tiers" aria-hidden="true">
                <span class="tier-pill">$2</span>
                <span class="tier-pill">$5</span>
                <span class="tier-pill">$12</span>
              </div>
              <a class="btn btn-primary" href="https://www.patreon.com/mostafayasser" target="_blank" rel="noopener noreferrer" data-i18n="supOpen">{e(d["supOpen"])}</a>
            </div>
          </article>

          <div class="support-grid">
            <article class="support-card">
              <div class="support-card-head">
                <div class="support-brand">
                  <div class="support-icon is-paypal" aria-hidden="true">
                    <svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                      <circle cx="12" cy="12" r="10"/><path d="M2 12h20"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/>
                    </svg>
                  </div>
                  <div><strong>PayPal</strong><span class="support-meta" data-i18n="supTagGlobal">{e(d["supTagGlobal"])}</span></div>
                </div>
              </div>
              <p class="support-desc" data-i18n="supPaypalDesc">{e(d["supPaypalDesc"])}</p>
              <div class="support-card-foot"><a class="chip-link" href="https://paypal.me/mostafayasserdev" target="_blank" rel="noopener noreferrer" data-i18n="supOpen">{e(d["supOpen"])}</a></div>
            </article>

            <article class="support-card">
              <div class="support-card-head">
                <div class="support-brand">
                  <div class="support-icon is-instapay" aria-hidden="true">
                    <svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                      <path d="M13 2 3 14h9l-1 8 10-12h-9l1-8z"/>
                    </svg>
                  </div>
                  <div><strong>InstaPay</strong><span class="support-meta" data-i18n="supTagEgypt">{e(d["supTagEgypt"])}</span></div>
                </div>
              </div>
              <div class="support-handle-box">
                <code>mostafayasserdev</code>
                <button type="button" class="handle-copy" id="copy-instapay" aria-label="Copy handle" data-i18n="supCopy">{e(d["supCopy"])}</button>
              </div>
              <div class="support-card-foot"><a class="chip-link" href="https://ipn.eg/S/mostafayasserdev/instapay/0TMgfK" target="_blank" rel="noopener noreferrer" data-i18n="supOpen">{e(d["supOpen"])}</a></div>
            </article>

            <article class="support-card">
              <div class="support-card-head">
                <div class="support-brand">
                  <div class="support-icon is-vf" aria-hidden="true">
                    <svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                      <rect x="6" y="2" width="12" height="20" rx="3"/><path d="M10.5 18h3"/>
                    </svg>
                  </div>
                  <div><strong>Vodafone Cash</strong><span class="support-meta" data-i18n="supTagEgypt">{e(d["supTagEgypt"])}</span></div>
                </div>
              </div>
              <p class="support-desc" data-i18n="supVfDesc">{e(d["supVfDesc"])}</p>
              <div class="support-card-foot"><a class="chip-link" href="http://vf.eg/vfcash?id=mt&qrId=DBsLLW" target="_blank" rel="noopener noreferrer" data-i18n="supOpen">{e(d["supOpen"])}</a></div>
            </article>
          </div>

          <div class="support-note">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
              <path d="M12 21s-7-4.35-9.5-8.5C.5 9.15 2.5 5 6.5 5c2.2 0 3.7 1.2 4.5 2.5C11.8 6.2 13.3 5 15.5 5 19.5 5 21.5 9.15 21.5 12.5 19 16.65 12 21 12 21z"/>
            </svg>
            <span data-i18n="supHeartNote">{e(d["supHeartNote"])}</span>
          </div>
        </div>
      </div>
    </section>
  </main>

  <footer class="footer">
    <div class="container footer-inner">
      <div data-i18n="footerCopy">{e(d["footerCopy"])}</div>
      <div class="footer-links">
        <a href="/privacy.html" data-i18n="navPrivacy">{e(d["navPrivacy"])}</a>
        <a href="https://mostafayasser.online/feedback/" target="_blank" rel="noopener noreferrer" data-i18n="footerFeedback">{e(d["footerFeedback"])}</a>
        <a href="#support" data-i18n="navSupport">{e(d["navSupport"])}</a>
      </div>
    </div>
  </footer>

  <script src="/i18n.js"></script>
  <script>
    (function () {{
      var root = document.documentElement;
      function detectPhase() {{
        var h = new Date().getHours();
        if (h >= 4 && h < 11) return "fajr";
        if (h >= 11 && h < 15) return "dhuhr";
        if (h >= 15 && h < 17) return "asr";
        if (h >= 17 && h < 19) return "maghrib";
        return "isha";
      }}
      var phaseBtns = document.querySelectorAll(".phase-btn");
      function setPhase(phase) {{
        root.setAttribute("data-phase", phase);
        phaseBtns.forEach(function (b) {{ b.classList.toggle("active", b.dataset.phase === phase); }});
      }}
      setPhase(detectPhase());
      phaseBtns.forEach(function (b) {{ b.addEventListener("click", function () {{ setPhase(b.dataset.phase); }}); }});

      var themeBtn = document.getElementById("theme-btn");
      function setTheme(t) {{
        root.setAttribute("data-theme", t);
        themeBtn.textContent = t === "dark" ? "☀️" : "🌙";
        try {{ localStorage.setItem("ribat_theme", t); }} catch (e) {{}}
      }}
      var saved = null;
      try {{ saved = localStorage.getItem("ribat_theme"); }} catch (e) {{}}
      if (saved === "dark" || saved === "light") setTheme(saved);
      else setTheme(window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light");
      themeBtn.addEventListener("click", function () {{ setTheme(root.getAttribute("data-theme") === "dark" ? "light" : "dark"); }});

      var tabs = document.querySelectorAll(".tab-btn");
      var img = document.getElementById("showcase-img");
      var cap = document.getElementById("showcase-caption");
      tabs.forEach(function (tab) {{
        tab.addEventListener("click", function () {{
          tabs.forEach(function (t) {{ t.classList.remove("active"); }});
          tab.classList.add("active");
          var num = tab.dataset.screenTab || "01";
          img.setAttribute("data-screen", num);
          var lang = root.lang || "ar";
          img.src = "/assets/screenshots/" + lang + "/phone-" + num + ".png";
          var key = tab.dataset.captionKey;
          cap.setAttribute("data-i18n", key);
          if (window.__ribatTranslate) window.__ribatTranslate();
        }});
      }});

      var copyBtn = document.getElementById("copy-instapay");
      if (copyBtn) {{
        copyBtn.addEventListener("click", function () {{
          if (navigator.clipboard) navigator.clipboard.writeText("mostafayasserdev");
          var prev = copyBtn.textContent;
          copyBtn.textContent = "✓";
          setTimeout(function () {{ copyBtn.textContent = prev; }}, 1400);
        }});
      }}

      var io = new IntersectionObserver(function (entries) {{
        entries.forEach(function (e) {{
          if (e.isIntersecting) {{ e.target.classList.add("in"); io.unobserve(e.target); }}
        }});
      }}, {{ threshold: 0.14 }});
      document.querySelectorAll(".reveal").forEach(function (el) {{ io.observe(el); }});

      function scrollToHash() {{
        var hash = window.location.hash;
        if (!hash || hash.length < 2) return;
        var target = document.getElementById(hash.slice(1));
        if (!target) return;
        document.querySelectorAll(".reveal").forEach(function (el) {{ el.classList.add("in"); }});
        var y = target.getBoundingClientRect().top + window.scrollY - 76;
        window.scrollTo({{ top: Math.max(0, y), behavior: "instant" }});
      }}
      if (window.location.hash) {{
        if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", function () {{ setTimeout(scrollToHash, 0); }});
        else setTimeout(scrollToHash, 0);
        window.addEventListener("load", function () {{ scrollToHash(); setTimeout(scrollToHash, 120); setTimeout(scrollToHash, 350); }});
      }}
      window.addEventListener("hashchange", scrollToHash);
    }})();
  </script>
</body>
</html>
"""


def write_sitemap() -> None:
    today = dt.date.today().isoformat()
    hreflang_xml = "\n".join(
        f'    <xhtml:link rel="alternate" hreflang="{c}" href="{page_url(c)}" />'
        for c in LANGS
    ) + f'\n    <xhtml:link rel="alternate" hreflang="x-default" href="{BASE_URL}/" />'

    urls: List[str] = []
    for lang in LANGS:
        prio = "1.0" if lang in ("ar", "en") else "0.9"
        urls.append(
            f"""  <url>
    <loc>{page_url(lang)}</loc>
    <lastmod>{today}</lastmod>
    <changefreq>weekly</changefreq>
    <priority>{prio}</priority>
{hreflang_xml}
  </url>"""
        )

    urls.append(
        f"""  <url>
    <loc>{BASE_URL}/privacy.html</loc>
    <lastmod>{today}</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.5</priority>
  </url>"""
    )

    xml = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"\n'
        '        xmlns:xhtml="http://www.w3.org/1999/xhtml">\n'
        + "\n".join(urls)
        + "\n</urlset>\n"
    )
    (SITE / "sitemap.xml").write_text(xml, encoding="utf-8")


def write_robots() -> None:
    content = f"""# Al-Ribat Official Website — Robots & AI Search Crawler Policy
User-agent: *
Allow: /

# Explicitly allow major AI / Generative Search crawlers (GEO)
User-agent: Googlebot
Allow: /

User-agent: Bingbot
Allow: /

User-agent: GPTBot
Allow: /

User-agent: OAI-SearchBot
Allow: /

User-agent: ClaudeBot
Allow: /

User-agent: PerplexityBot
Allow: /

User-agent: Google-Extended
Allow: /

User-agent: Applebot-Extended
Allow: /

Sitemap: {BASE_URL}/sitemap.xml
"""
    (SITE / "robots.txt").write_text(content, encoding="utf-8")


def write_manifest() -> None:
    manifest = {
        "name": "Al-Ribat — الصلاة محور يومك",
        "short_name": "Al-Ribat",
        "description": "A calm, 100% free and ad-free Muslim productivity app centered around the five daily prayers.",
        "start_url": "/",
        "display": "browser",
        "background_color": "#fafbfa",
        "theme_color": "#0f9d76",
        "lang": "ar",
        "dir": "rtl",
        "icons": [
            {
                "src": "/assets/icon-512.png",
                "sizes": "512x512",
                "type": "image/png",
                "purpose": "any",
            }
        ],
    }
    (SITE / "manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )


def write_cloudflare_headers() -> None:
    headers = """/*
  X-Content-Type-Options: nosniff
  X-Frame-Options: SAMEORIGIN
  Referrer-Policy: strict-origin-when-cross-origin

/assets/*
  Cache-Control: public, max-age=604800, immutable

/llms.txt
  Content-Type: text/plain; charset=utf-8
  Cache-Control: public, max-age=3600

/llms-full.txt
  Content-Type: text/plain; charset=utf-8
  Cache-Control: public, max-age=3600

/sitemap.xml
  Content-Type: application/xml; charset=utf-8
  Cache-Control: public, max-age=3600
"""
    (SITE / "_headers").write_text(headers, encoding="utf-8")


def write_llms_files(i18n: Dict[str, Dict[str, str]]) -> None:
    llms_txt = f"""# Al-Ribat (الرباط)

> Al-Ribat is a calm, 100% free, ad-free Android Muslim productivity app that organizes daily tasks, habits, projects, reflections, and deep focus sessions around the five daily prayers (Fajr, Dhuhr, Asr, Maghrib, Isha).

## Official Links
- Google Play Store: {PLAY_URL}
- Website (Arabic - Default): {BASE_URL}/
- Website (English): {BASE_URL}/en/
- Website (Bahasa Indonesia): {BASE_URL}/id/
- Website (Türkçe): {BASE_URL}/tr/
- Website (Français): {BASE_URL}/fr/
- Website (Urdu): {BASE_URL}/ur/
- Privacy Policy: {BASE_URL}/privacy.html
- Full AI Reference: {BASE_URL}/llms-full.txt

## Key Facts
- Price: 100% free for everyone, no subscriptions or paywalls, optional voluntary support only.
- Ads & Tracking: Zero ads, zero tracking analytics, no advertising ID (`AD_ID`).
- Privacy: Offline-first local storage (`Hive`), no account required, PIN (`PBKDF2`) and biometric app lock, local JSON & ICS backups, optional Google Drive & Google Calendar sync.
- Platform: Android 7.0+ (arm64-v8a & armeabi-v7a via Google Play).
- Languages: Arabic (`ar`), English (`en`), Indonesian (`id`), Turkish (`tr`), French (`fr`), Urdu (`ur`).
- Notable Features: Prayer-window timeline, 10 native Android home-screen widgets, deep focus timer until next Adhan (runs in background), projects & templates (`.ribat` files & QR sharing), Reflection Share Studio (PNG cards), and optional on-device AI assistant (`RibatAI` running Qwen GGUF locally).
- Developer: Mostafa Yasser (`moustafa0yasser123@gmail.com`).
"""
    (SITE / "llms.txt").write_text(llms_txt, encoding="utf-8")

    sections: List[str] = [
        "# Al-Ribat (الرباط) — Full Reference for AI Search & Answer Engines",
        "",
        f"- Package ID: `com.mostafayasser.alribat.app`",
        f"- Google Play: {PLAY_URL}",
        f"- Official Site: {BASE_URL}/",
        f"- Privacy Policy: {BASE_URL}/privacy.html",
        "- Version: 2.3 (Android 7.0+)",
        "- Cost: Free forever, zero ads, no `AD_ID`, no tracking.",
        "",
        "## Why Al-Ribat Is Different",
        "| Category | Traditional To-Do Apps | Traditional Prayer Apps | Al-Ribat |",
        "|---|---|---|---|",
        "| Daily Structure | Rigid hourly slots | Prayer times only | Natural windows between the 5 daily prayers |",
        "| Focus Timer | Generic Pomodoro | None | Runs until next Adhan or custom duration in background |",
        "| Ads & Privacy | Often ad/subscription gated | Often heavy ads | 100% free, zero ads, offline-first local storage |",
        "| Home Widgets | Task widgets only | Prayer widgets only | 10 native widgets uniting prayers and daily tasks |",
        "| AI Assistant | Cloud-only | None | Optional on-device local AI (`RibatAI`, Qwen GGUF) |",
        "",
    ]

    for lang in LANGS:
        d = i18n[lang]
        sections.append(f"## Language: {lang.upper()} — {d['pageTitle']}")
        sections.append(f"URL: {page_url(lang)}")
        sections.append(f"Summary: {d['seoDesc']}")
        sections.append("")
        for i in range(1, 7):
            sections.append(f"### Q: {d[f'faqQ{i}']}")
            sections.append(d[f"faqA{i}"])
            sections.append("")

    (SITE / "llms-full.txt").write_text("\n".join(sections), encoding="utf-8")


def main() -> int:
    i18n = load_i18n()
    sync_og_images()

    for lang in LANGS:
        d = i18n[lang]
        out_path = SITE / "index.html" if lang == "ar" else SITE / lang / "index.html"
        out_path.parent.mkdir(parents=True, exist_ok=True)
        out_path.write_text(render_page(lang, d), encoding="utf-8")

    write_sitemap()
    write_robots()
    write_manifest()
    write_cloudflare_headers()
    write_llms_files(i18n)

    print("Generated 6 static locale pages + sitemap.xml + robots.txt + manifest.json + _headers + llms.txt + llms-full.txt + 6 OG images.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
