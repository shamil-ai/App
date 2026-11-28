# Phase 6 Fidelity Checklist — Manhajul Hidaya

Verified strictly against extracted CSS/HTML/JS values in [design_spec.md](design_spec.md) and [site_map.md](site_map.md) (no browser screenshots available in Termux).

## 1. Per-Page & Per-Section Verification

| Page | Section | Status | Notes / Reason |
|---|---|---|---|
| **Home (`index.html`)** | Top green utility bar (`MANHAJUL HIDAYA`, social icons, `Login/Register` dropdown -> Candidate `Login` / `Registration`) | **Matches exactly** | `#059669`, `11.5px`/`13px` responsive text, white `Login/Register` pill, `210px` dropdown overlay |
| **Home (`index.html`)** | Sticky white main navbar (`caligraphy-dars-g.png`, collapsible drawer with `Manhaj Festival` 4-item submenu) | **Matches exactly** | `#FFFFFF`, `12px` vertical padding, `40px` logo height, `shadow-sm` |
| **Home (`index.html`)** | Hero video (`manhajul.webm`, scrim `rgba(15,23,42,0.55)`, `MANHAJUL HIDAYA / DA'WA CAMPUS`, `Read More`, `#muteBtn`) | **Matches exactly** | `55vh` (`<=991px`) / `70vh` (`>991px`), `20px` bottom radius, `1000ms` fade-in, `45x45` mute button, unmute on first tap |
| **Home (`index.html`)** | Overlapping Info Cards (`MANHAJ PROJECTS` green gradient, `MANHAJ FESTIVAL` white card, `42x42` arrow buttons) | **Matches exactly** | `-30px` (`<=768px`) / `-50px` overlap, `40px` padding, `20px` radius, `SlideScrollText` + `ScrollReveal` |
| **Home (`index.html`)** | Director section (`usthad.jpg`, `DIRECTOR`, `ALI ABDUNOOR BUKHARI POOKKOTTUR`, bio) | **Matches exactly** | `#B45309` eyebrow, `28px` heading, `SlideScrollText` per-character opacity reveal (`0.1 -> 1.0`) |
| **Home (`index.html`)** | Admission `Join Now` banner | **Matches exactly** | `#059669 -> #10B981` gradient, `20px` radius, `#F4C542` handshake icon, `.btn-yellow` -> `/admission.html` |
| **Home (`index.html`)** | About Us (`#about`, `dars.jpg`, `ABOUT US`, body) | **Matches exactly** | `#FFFFFF` bg, `80px` vertical padding, `SlideScrollText` body, `#about` anchor scroll |
| **Home (`index.html`)** | Counter grid (`100+ Alumni`, `50+ Students`, `2+ Institutions`, `14+ Years`) | **Matches exactly** | `#0F172A` bg, `minmax(130px, 1fr)` grid (`2x2` on mobile), `#10B981` numbers, `30ms` step timer (`target/40`) |
| **Home (`index.html`)** | Testimonials (`TESTIMONIALS`, `What People Say`, 2 quotes, dot indicators) | **Matches exactly** | `5000ms` auto-advance, `500ms` fade transition, `#F4C542` pill active dot (`20x10`) |
| **Home (`index.html`)** | News (`04 May`, `Admission Open for 2026-27 Academic Year`, `Admission Details`) | **Matches exactly** | `5px` `#10B981` left border, `#D1FAE5` date box, `.btn-yellow` -> `/admission.html` |
| **Home (`index.html`)** | Expert team dark CTA banner (`Get better opinion from our expert team.`, `Contact Us`) | **Matches exactly** | `#0F172A` bg, `40px` vertical padding, `.btn-yellow` -> `/contact.html` |
| **Home (`index.html`)** | Footer (emblem, calligraphy, tagline, 6 links, address, phone, email, social, copyright, scroll-to-top) | **Matches exactly** (emblem fallback) | `Logo-w.png` 404s on live server (`TODO(UNVERIFIED)`); uses exact HTML `onerror` fallback `main/main/logo.png` (`80px`) |
| **Home (`index.html`)** | Floating WhatsApp FAB & Malayalam AI Assistant | **Matches exactly** | `#25D366` `55x55` FAB; `#059669->#10B981` `60x60` chat FAB, `70vh` mobile window, 4 quick chips, 3-dot typing, 42 intents + `questions.js` + fuzzy brain |
| **Manhaj Projects** | Top bar, navbar, green page banner (`MANHAJ PROJECTS`), 9 project cards, footer | **Matches exactly** | `9` project cards (`SABQ`..`LITERARY VENUES`), `220px` image height, `40x3px` `#10B981` title underline |
| **Manhaj Festival** | Top bar, navbar (with `Alif Gallery`), `Alif 2k26` (`Pacifico`) hero, `ABOUT Fest` + 2x2 grid (`festhome1–4.png`), 3 counters (`2 Days`, `1 Stages`, `70 programs`), `WHAT IS WAITING FOR YOU?` (`ART FIGHT` 12 items, `STAGE EVENTS` 10 items) | **Matches exactly** | `Pacifico` `44.8px` mobile H1, `#D1FAE5` subtitle, `50px` pill buttons, `40ms` step counter (`target/30`) |
| **Manhaj Festival** | `Check Results` (`#results` search, Category/Item bottom sheets, `Open Alif Gallery`) | **UNVERIFIED** (live result PNGs) | UI, `400ms` spring bottom sheets, search dropdown & `"No Results Uploaded Yet"` match live site (`kUseResultPlaceholders = false`); 70 `Results/*.png` return 404 on live server (`TODO(UNVERIFIED)`) |
| **Alif Gallery** | Emerald `#0E9F6E` header, remote `gallery.json` folder pills (`Alif 5.0` unlocked; `"msa"` password on older folders), 4-col mobile grid, download, swipeable lightbox, footer | **Matches exactly** | Matches `alif-gallery.html` + `js/alif-gallery.js` behavior and colors |
| **Admission Form** | Navbar, `#F4F4F9` bg, 4 numbered sections, class selector (`8th/9th/11th`), optional photo picker, duplicate-email guard, `MHD26A`/`MH2026` ID gen, success dialog -> Login, compact footer | **Matches exactly** | Exact field labels, placeholders, validation & local dummy storage logic (`UI_ONLY`) |
| **Candidate Login** | Top green bar (`Home`), card (`d-none d-md-block` video on >=768px), `Applicant` badge, icon inputs, `Login Securely`, error dialog, `Register Here`, compact footer | **Matches exactly** | Exact `#F1F5F9` icon inputs, local auth verification & error string |
| **Candidate Dashboard** | Auth guard, `Logout` confirm, `Active Student` badge, gradient profile card, blue-green Reg/Adm banner, 6-cell meta grid, announcement + Print/ID summary, 2x2 quick actions | **Matches exactly** | Exact gradients, colors, icons & `'No pending assignments.'` alert |
| **Contact Us** | Navbar (4 items), `manhajul.webm` hero (`CONTACT US`), floating form + map card, floating labels, `600ms` send + alert, 3 info cards, footer | **UNVERIFIED** (live map tiles offline) | Form, animations & info cards match CSS; live Google Maps `iframe` tile rendering (`WebViewWidget` + Web fallback) marked `TODO(UNVERIFIED)` until device test |
| **Visual / Cross-Screen** | Live browser computed DOM boxes & `docs/reference/` screenshots at `360/390/412/768/1280px` | **UNVERIFIED** | No browser/Chromium binary in Termux (`TODO(UNVERIFIED)`); verified strictly against extracted CSS/Bootstrap tokens |

## 2. Technical & `pubspec.yaml` Verification

- [x] `pubspec.yaml` declares `go_router`, `video_player`, `url_launcher`, `font_awesome_flutter`, `shared_preferences`, `image_picker`, `http`, `webview_flutter`, `flutter_lints`, `flutter_launcher_icons`, `flutter_native_splash`.
- [x] All `assets/main/main/`, `assets/main/festhome/`, `assets/main/projects/`, `assets/icon/`, `assets/data/`, and all 10 font `.ttf` files (`Poppins`, `Pacifico`, `NotoSansMalayalam`) exist on disk.
- [x] Zero broken local `.dart` imports (`BAD_IMPORTS: []`).
- [x] Zero hard-coded colors or arbitrary shadows in `lib/screens/` (all reference `AppColors`, `AppSpacing`, `AppTextStyles`).
- [x] Portrait lock (`SystemChrome` + `AndroidManifest.xml`), `com.grafyxora.manhaj` package ID, `Manhajul Hidaya` app label, `INTERNET` permission, `<queries>` for `https`/`tel`/`mailto`, and GitHub Actions `.github/workflows/build.yml` configured.
- [x] `docs/source_dump/All questions*` ignored in `.gitignore`; `assets/data/all_questions_summary.json` (62 KB) bundled.
