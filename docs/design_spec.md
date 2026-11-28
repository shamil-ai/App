# Design Specification — Manhajul Hidaya

Extracted directly from `docs/source_dump/css/*.css`, `docs/source_dump/bootstrap.min.css`, `docs/source_dump/*.html`, and `docs/source_dump/js/*.js`.

> **Environment Extraction Note (`UNVERIFIED` items):**
> Because this workspace runs on Termux without a browser agent or headless Chromium binary, live DOM `getComputedStyle()` measurements and `docs/reference/` screenshots at 360/390/412/768/1280px could **not** be captured. All CSS tokens, breakpoints, colors, font families, spacing, shadows, radii, and animation parameters below are extracted verbatim from the live site's CSS/JS files; items that depend on live browser rendering or missing server files are explicitly marked `UNVERIFIED`.

---

## 1. Color Table (Exact Hex & RGBA Tokens)

| Token Name | Value | Source CSS | Usage |
|---|---|---|---|
| `--primary-green` | `#059669` | `index.css`, `manhaj-projects.css`, `Manhajul-fest.css`, `admission.css`, `login-candidate.css`, `contact.css`, `candidate-dashboard.css` | Top navbar bar, green gradient start, primary buttons, active nav link, icons, chat header/user bubble, date box text, focus border |
| `--light-green` | `#10b981` | `index.css`, `manhaj-projects.css`, `Manhajul-fest.css`, `admission.css`, `contact.css` | Green gradient end, counter numbers, news item left border (`5px`), hover accents, Alif Gallery button border |
| `brand-green` (Gallery) | `#0e9f6e` | `alif-gallery.js`, `alif-gallery.css` | Alif Gallery header background, scrollbar thumb, download button, active tab text |
| `--pale-green` | `#d1fae5` | `index.css`, `manhaj-projects.css`, `Manhajul-fest.css`, `contact.css`, `login-candidate.css` | Light card arrow circle bg, testimonial text (`#d1fae5`), news date box bg, applicant badge bg, chatbot quick suggestion bg, contact icon wrapper bg, Fest subtitle |
| `--bg-color` (Main) | `#f8fafc` | `index.css`, `manhaj-projects.css`, `Manhajul-fest.css`, `login-candidate.css`, `contact.css` | Page background across Home, Projects, Fest, Login, Contact; chat body bg |
| `--bg-color` (Admission) | `#f4f4f9` | `admission.css` | Admission page background |
| `--bg-color` (Dashboard) | `#f4f7fa` | `candidate-dashboard.css` | Candidate Dashboard page background |
| `bg-gray-50` (Gallery) | `#f9fafb` | `alif-gallery.html` (Tailwind) | Alif Gallery page background |
| `--card-bg` / `--white` | `#ffffff` | All CSS files | Cards, main navbar, About section bg, bottom sheet bg |
| `--text-dark` | `#0f172a` | All CSS files | Headings, body text, nav links, dark sections (`counter-section`, `cta-banner`, `custom-footer`) |
| `--text-muted` | `#64748b` | `index.css`, `manhaj-projects.css`, `Manhajul-fest.css`, `contact.css` | Body paragraphs, date box month, labels, divider |
| `--yellow-gold` | `#f4c542` | `index.css`, `contact.css` | `btn-yellow` CTA buttons, active testimonial dot, testimonial `TESTIMONIALS` eyebrow, handshake icon, top bar social hover |
| Yellow hover | `#ffd659` | `index.css` | `.btn-yellow:hover` |
| Eyebrow amber | `#b45309` | `index.css` | `.sub-title` (`DIRECTOR`, `ABOUT US`) |
| Dark button | `#1e293b` | `index.css` | `.btn-login-dark` (`Registration`), hero fallback bg, login hover `#0f172a` |
| Slate 200 border | `#e2e8f0` | `Manhajul-fest.css`, `admission.css`, `login-candidate.css`, `contact.css`, `candidate-dashboard.css` | Card borders, input borders, divider lines |
| Slate 300 border | `#cbd5e1` | `index.css`, `Manhajul-fest.css`, `admission.css` | Input borders, bottom sheet handle bar, footer muted text |
| Slate 100 | `#f1f5f9` | `index.css`, `manhaj-projects.css`, `Manhajul-fest.css`, `login-candidate.css`, `contact.css` | Card borders, chat input bg, login input box bg |
| Slate 400 | `#94a3b8` | `index.css` | Counter labels (`Alumni`, `Students`, `Institutions`, `Years`) |
| Footer text | `#e2e8f0`, `#cbd5e1`, `#f8fafc` | `index.css`, `manhaj-projects.css`, etc. | Footer base text `#e2e8f0`, desc/address `#cbd5e1` (or `#f8fafc` on subpages), links `#f8fafc` |
| Hero video overlay | `rgba(15, 23, 42, 0.55)` | `index.css` | Home hero video scrim (`0.6` on `contact.css`) |
| Login video overlay | `linear-gradient(180deg, rgba(15,23,42,0.2) 0%, rgba(5,150,105,0.8) 100%)` | `login-candidate.css` | Login left video overlay |
| WhatsApp green | `#25d366` | `index.css` | `.whatsapp-float` FAB |
| Logout red | `#ef4444` (hover `#dc2626`) | `candidate-dashboard.css` | `.btn-logout-top` |
| Bootstrap badge success | `#28a745` | `bootstrap.min.css` | `Active Student` badge on Dashboard |
| Dashboard profile top gradient | `linear-gradient(180deg, #e0f2fe 0%, #f0fdf4 100%)` | `candidate-dashboard.css` | Profile avatar header card |
| Dashboard blue-green banner | `linear-gradient(135deg, #065f46 0%, #0284c7 100%)` | `candidate-dashboard.css` | Course & Reg/Adm badge banner |
| Dashboard announcement box | `#eef2ff` (border `#c7d2fe`), primary `#007bff` | `candidate-dashboard.html`, `bootstrap.min.css` | Important Announcement card |

---

## 2. Typography & Fonts

| Font Family | Weights Bundled | Source | Where Used |
|---|---|---|---|
| `Poppins` | 300, 400, 500, 600, 700 (`assets/fonts/Poppins-*.ttf`) | Google Fonts CSS (`index.html`, etc.) | Primary UI font across all pages (`* { font-family: 'Poppins', sans-serif; }`) |
| `Pacifico` | 400 (`assets/fonts/Pacifico-400.ttf`) | Google Fonts CSS (`Manhajul-fest.html`) | `Alif 2k26` hero H1 on Manhaj Festival page |
| `NotoSansMalayalam` | 400, 500, 600, 700 (`assets/fonts/NotoSansMalayalam-*.ttf`) | Bundled fallback for Malayalam glyphs | AI Chatbot Malayalam UI, contact page title, Malayalam answers (ensures zero missing glyphs on Android/Web) |

### Typography Scale (Mobile 360 / 390 / 412 vs Tablet 768 vs Desktop 1280)
Note: Root `html` font-size is browser default `16px` (`1rem = 16px`). Media query `@media (max-width: 600px)` sets `body { font-size: 14px; }`, `601–1024px` sets `15px`, `1025–1440px` sets `16px`.
For `clamp(min, Xvw, max)` values, exact mathematical evaluation at target widths:

| Element | CSS Rule | 360px | 390px | 412px | 768px | 1280px | Weight / Line Height / Extra |
|---|---|---|---|---|---|---|---|
| Body default | `14px` (<=600), `15px` (601-1024), `16px` (1025-1440) | `14px` | `14px` | `14px` | `15px` | `16px` | 400, `lh: 1.6` |
| Top bar brand (Home) | `11.5px` (<=480), `13px` (>480) | `11.5px` | `11.5px` | `11.5px` | `13px` | `13px` | 700, uppercase, `ls: 0.5px` |
| Top bar login btn | `11px` (<=480), `12px` (>480) | `11px` | `11px` | `11px` | `12px` | `12px` | 600 |
| Main nav link | `15px` (Home), `14px` (Projects/Fest) | `15px` | `15px` | `15px` | `15px` | `15px` | 500 |
| Hero H1 (Home) | `clamp(2rem, 5vw, 3.5rem)` | `32px` | `32px` | `32px` | `38.4px` | `56px` | 700, `lh: 1.3`, `ls: 1px`, white |
| Projects Banner H1 | `clamp(2.2rem, 5vw, 3.5rem)` | `35.2px` | `35.2px` | `35.2px` | `38.4px` | `56px` | 700, `ls: 2px`, uppercase |
| Fest Hero H1 | `2.8rem` (<=768), `clamp(2.5rem, 6vw, 4.5rem)` (>768) | `44.8px` | `44.8px` | `44.8px` | `44.8px` | `72px` | `Pacifico`, 400, `ls: 2px` |
| Fest Subtitle | `clamp(1.1rem, 3vw, 1.5rem)` | `17.6px` | `17.6px` | `17.6px` | `23.04px` | `24px` | 600, uppercase, `ls: 1px` |
| Contact Hero H1 | `clamp(2rem, 5vw, 3rem)` | `32px` | `32px` | `32px` | `38.4px` | `48px` | 700, uppercase, `ls: 1px` |
| Eyebrow `.sub-title` | `14px` | `14px` | `14px` | `14px` | `14px` | `14px` | 600, uppercase, `ls: 1px` |
| Section H2 (Director/News/Testimonials/Fest) | `28px` / `2rem` (`32px`) | `28–32px` | `28–32px` | `28–32px` | `28–32px` | `28–32px` | 700, `lh: 1.3` |
| Info Card H3 | `22px` | `22px` | `22px` | `22px` | `22px` | `22px` | 700 |
| Counter H3 (Home) | `clamp(2rem, 5vw, 2.8rem)` | `32px` | `32px` | `32px` | `38.4px` | `44.8px` | 700, `#10b981` |
| Counter H3 (Fest) | `3rem` (`48px`) | `48px` | `48px` | `48px` | `48px` | `48px` | 700, `#059669` |
| Counter label P | `14px` (Home) / `16px` (Fest) | `14px` | `14px` | `14px` | `14px` | `14px` | 400/500, uppercase, `ls: 1px` |
| Testimonial Quote | `clamp(1rem, 3vw, 1.15rem)` | `16px` | `16px` | `16px` | `18.4px` | `18.4px` | italic, `lh: 1.7` |
| CTA Banner H2 | `clamp(1.2rem, 3vw, 1.8rem)` | `19.2px` | `19.2px` | `19.2px` | `23.04px` | `28.8px` | 600 |
| News Title H4 | `18px` | `18px` | `18px` | `18px` | `18px` | `18px` | 600, `lh: 1.3` |
| Date Box Number / Month | `22px` / `12px` | `22px`/`12px` | `22px`/`12px` | `22px`/`12px` | `22px`/`12px` | `22px`/`12px` | 700 / 500 uppercase |
| Button `.btn-yellow` | `13px` | `13px` | `13px` | `13px` | `13px` | `13px` | 700, uppercase |
| Footer text / links | `14px`, copyright `13px` | `14px`/`13px` | `14px`/`13px` | `14px`/`13px` | `14px`/`13px` | `14px`/`13px` | 400 |
| Chat bubble text / chips | `13.5px` / `12px` | `13.5px`/`12px` | `13.5px`/`12px` | `13.5px`/`12px` | `13.5px`/`12px` | `13.5px`/`12px` | 400 |

---

## 3. Spacing, Radii, Shadows & Breakpoints

- **Container width**: `96%` with `padding: 5px` at `<=600px`; `92%` (`90%` at `601–1024px`), `max-width: 1200px` (Bootstrap `.container` adds `15px` horizontal padding; note `index.css` overrides `.container { padding: 5px }` under `@media (max-width: 600px)`).
- **Radii**: `--radius-md: 12px`, `--radius-lg: 20px`, buttons `8px` (`btn-yellow`, `submit-btn`), pill buttons `50px` (`btn-action`, Fest search bar), login badge `20px`, chat chips `15px`, bottom sheet top `24px`, Fest hero bottom `30px`, circular FABs/icons `50%`.
- **Shadows**:
  - `--shadow-sm`: `0 2px 4px rgba(0, 0, 0, 0.05)`
  - `--shadow-md`: `0 10px 15px -3px rgba(0, 0, 0, 0.05), 0 4px 6px -2px rgba(0, 0, 0, 0.03)`
  - `--shadow-lg`: `0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04)`
  - Yellow button shadow: `0 4px 14px rgba(244, 197, 66, 0.4)`
  - FABs: WhatsApp `0 4px 15px rgba(0,0,0,0.2)`, AI Chat `0 4px 15px rgba(0,0,0,0.3)`
- **Media Queries across stylesheets**:
  - `max-width: 480px`: compacts top green bar (`brand-title: 11.5px`, `social-links gap: 12px`, `font-size: 14px`, `btn-top-login: 11px, padding: 4px 8px`)
  - `max-width: 576px`: AI chat window full-width mobile sheet (`bottom: 85px, left: 15px, right: 15px, width: calc(100vw - 30px), height: 70vh, max-height: 520px`)
  - `max-width: 600px`: `body { font-size: 14px }`, `.container { width: 96%; padding: 5px }`, `.row, .flex { flex-direction: column !important }`, Contact info cards 1 col, Contact hero `32vh`, Contact grid wrapper padding `20px`, `margin-top: -30px`
  - `max-width: 767px`: Login video container `min-height: 200px` (hidden on `<md` `d-none d-md-block`), form area padding `30px 20px`
  - `max-width: 768px`: `.info-cards-section { margin-top: -30px }`, `.banner-flex` centered, `.footer-container` / `.footer-bottom` stacked column & centered, `.divider` hidden, Fest `.about-grid` / `.ent-grid` / `.counter-grid` 1 column, Projects grid 1 column, Dashboard meta grid 1 column
  - `max-width: 991px`: Home `.director-grid`, `.about-grid` 1 column (`gap: 30px`), `.hero-section { min-height: 55vh }`, Fest navbar brand max-width `80%`, img max-height `40px`
  - `max-width: 992px`: Contact `.grid-wrapper` 1 col (`padding: 30px`), `.info-cards-section` 2 cols
  - `601px–1024px`: `body { font-size: 15px }`, `.container { width: 90% }`
  - `1025px–1440px`: `body { font-size: 16px }`
  - `>=1441px`: `body { font-size: 19px }`, `.container { max-width: 1650px }`

---

## 4. Per-Page & Per-Section Layout Spec (Mobile 360–412px focus + Responsive)

### 4.1 Home (`index.html`)
1. **Top Green Bar (`.top-navbar-green`)**: `#059669`, padding `8px 0`, `z-index: 1030`. Row (note: `.d-flex` without `flex-row` stays horizontal row on mobile! `justify-content-between align-items-center`): Left `MANHAJUL HIDAYA` (`11.5px` bold white), Center 3 social icons (`gap: 12px`, `14px` white), Right white pill button `Login/Register` (`11px`, `#059669` text, `radius: 6px`, `padding: 4px 8px`). Tapping opens `.login-dropdown-menu` (`min-width: 210px`, white, `radius: 10px`, `shadow-lg`): `Candidate` (`14px` bold `#059669`), `Login` full-width green button (`#059669`), `Registration` full-width dark button (`#1e293b`), `<hr>`.
2. **Main Sticky Navbar (`.main-navbar`)**: White, `padding: 12px 0`, `shadow-sm`, `border-bottom: 1px solid rgba(0,0,0,0.05)`. Left: `caligraphy-dars-g.png` (`max-height: 40px`). Right (on `<992px`): hamburger toggler expanding collapsible menu (`Home`, `Manhaj Projects`, `Manhaj Festival` expandable submenu with 4 items, `Admission Form`, `Contact Us`).
3. **Hero Section (`.hero-section`)**: Full width, `min-height: 55vh` (`<=991px`) / `70vh` (`>991px`), bottom radius `20px`, `#1e293b` fallback. Background video `manhajul.webm` (`BoxFit.cover`, loop, muted initially, unmutes on first body tap or `#muteBtn` toggle). Overlay `rgba(15, 23, 42, 0.55)`. Bottom-right `45x45` circular audio toggle button (`rgba(0,0,0,0.6)` bg, `2px solid #fff`, `bottom: 20px, right: 20px`). Center content: `MANHAJUL HIDAYA\nDA'WA CAMPUS` (`32px` bold white, `lh: 1.3`, text shadow) + `Read More` `.btn-yellow` (`padding: 12px 28px`, `radius: 8px`, bold uppercase `13px`, `#f4c542` bg, `#000` text) scrolling to `#about`.
4. **Info Cards (`.info-cards-section`)**: Overlaps hero by `-30px` (`<=768px`) / `-50px` (`>768px`), `padding-bottom: 40px`, 1 col on mobile (`gap: 30px`).
   - Card 1 (`.green-card`): Linear gradient `#059669` -> `#10b981`, padding `40px`, `radius: 20px`, `shadow-md`. Title `MANHAJ PROJECTS` (`22px` bold white), body `.slide-scroll` character-reveal text (`white`), bottom-right `42x42` circular arrow button (`rgba(255,255,255,0.25)` bg, `#059669` arrow icon) -> `manhaj-projects.html`.
   - Card 2 (`.light-card`): White bg, `1px solid #f1f5f9`, padding `40px`, `radius: 20px`, `shadow-md`. Title `MANHAJ FESTIVAL` (`22px` bold `#0f172a`), body `.slide-scroll` (`#0f172a`), bottom-right `42x42` circular arrow button (`#d1fae5` bg, `#059669` icon) -> `Manhajul-fest.html`.
5. **Director Section (`.director-section`)**: `padding: 80px 0`, stacked 1 col on `<992px` (`gap: 30px`). Top: `usthad.jpg` (`radius: 20px`, `shadow-md`, square/cover). Bottom: `DIRECTOR` eyebrow (`14px` `#b45309` bold uppercase `ls: 1px`), H2 `ALI ABDUNOOR BUKHARI POOKKOTTUR` (`28px` bold `#0f172a`), bio `.slide-scroll` character-reveal paragraph.
6. **Join Banner (`.join-banner`)**: Inside `.container`, gradient `#059669` -> `#10b981`, `padding: 35px 20px`, `radius: 20px`, `shadow-md`. Centered flex column/wrap (`gap: 20px`): yellow handshake icon (`28px` `#f4c542`) + `Admission Form` (`19.2px` semibold white) + `Join Now` `.btn-yellow` -> `admission.html`.
7. **About Section (`.about-section`, `#about`)**: White bg, `padding: 80px 0`, stacked 1 col (`gap: 30px`). Text block (`ABOUT US` eyebrow `#b45309` + `.slide-scroll` paragraph) followed by `dars.jpg` (`radius: 20px`, `shadow-md`).
8. **Counter Section (`.counter-section`)**: `#0f172a` bg, `padding: 60px 0`. Grid (`repeat(auto-fit, minmax(130px, 1fr))` -> 2x2 on 360/390/412px! Note: `minmax(130px, 1fr)` fits 2 columns on 360px since `130*2 + 30 = 290px < 345px`, `gap: 30px`), centered items: `100+` `Alumni`, `50+` `Students`, `2+` `Institutions`, `14+` `Years` (numbers `32px` bold `#10b981`, labels `14px` `#94a3b8` uppercase).
9. **Testimonial Section (`.testimonial-section`)**: Gradient `#059669` -> `#10b981`, `padding: 80px 0`. Eyebrow `TESTIMONIALS` (`#f4c542`), H2 `What People Say` (bold white), auto-rotating 2-slide italic quote (`16px`, `#d1fae5`, 5000ms interval), dot indicators (`10x10` `rgba(255,255,255,0.4)`, active `20x10` pill `#f4c542`).
10. **News Section (`.news-section`)**: `#f8fafc` bg, `padding: 80px 0`. H2 `News` centered, `.news-item` white card (`padding: 20px`, `radius: 12px`, `border-left: 5px solid #10b981`, `shadow-sm`, `gap: 15px`): date box `04` / `May` (`#d1fae5` bg, `padding: 12px 15px`, `radius: 8px`, `min-width: 80px`, `22px` bold `#059669` + `12px` `#64748b` uppercase) + title `Admission Open for 2026-27 Academic Year` (`18px` semibold) + summary. Below: centered `Admission Details` `.btn-yellow` -> `admission.html`.
11. **CTA Banner (`.cta-banner`)**: `#0f172a` bg, `padding: 40px 0`. Centered flex (`gap: 20px`): `Get better opinion from our expert team.` (`19.2px` semibold white) + `Contact Us` `.btn-yellow` -> `contact.html`.
12. **Footer (`.custom-footer`)**: `#0f172a` bg, `padding: 50px 0 20px`. Left: `logo.png` (`80px` wide, fallback from 404 `Logo-w.png`), `caligraphy-dars-w.png` (`180px` wide), description (`14px`, `#cbd5e1`). Center: 6 links (`Home`, `About`, `Projects`, `Events`, `Colleges`, `Contact Us`). Right: Address (`Al Manhajul Hidaya, Nediyiruppu, Malappuram DT, Kerala, India – 673638`), `+91 9895580156`, `manhajulhidayacm@gmail.com`. Bottom bar (`border-top: 1px solid rgba(255,255,255,0.1)`): `© 2026 Al Manhajul Hidaya` / `All Rights Reserved`, social icons + scroll-to-top chevron button.
13. **Floating Widgets (Home only)**:
    - WhatsApp FAB: `55x55` circle `#25d366`, `bottom: 25px, right: 25px`, `z-index: 100`.
    - AI Chatbot FAB: `60x60` circle gradient `#059669` -> `#10b981`, `bottom: 95px, right: 25px`, `z-index: 100`.
    - AI Chat Window (on `<576px`): `bottom: 85px, left: 15px, right: 15px`, `height: 70vh` (`max-height: 520px`), `radius: 12px`, `shadow-lg`, header `#059669` `MANHAJ AI ASSISTANT` + close X, body `#f8fafc` with initial Malayalam welcome message + 4 quick-reply pills (`അഡ്മിഷൻ`, `അലിഫ് ഫെസ്റ്റ്`, `കോഴ്സുകൾ`, `സ്ഥലം / ഫോൺ`), footer input (`ചോദ്യങ്ങൾ ഇവിടെ ടൈപ്പ് ചെയ്യുക...`) + circular send button.

### 4.2 Manhaj Projects (`manhaj-projects.html`)
- Top green bar (with YouTube + Instagram only) + Main white sticky navbar.
- Page Banner: gradient `#059669` -> `#10b981`, `padding: 60px 20px` (`<=768px`), bottom `radius: 12px` (`<=768px`), H1 `MANHAJ PROJECTS`, subtitle `Nurturing values through quality activities`.
- 9 Project Cards in 1-col mobile grid (`padding: 20px 15px 40px`, `gap: 25px`): each card white, `radius: 20px`, `shadow-md`, `border: 1px solid #f1f5f9`, top image `height: 220px` (`BoxFit.cover`), content padding `25px 20px`, H3 with `40x3px` `#10b981` underline bar, muted description.
  1. `SABQ` (`sabq.jpg`)
  2. `QUR'AN RECITATION` (`quran.jpg`)
  3. `SPECIAL CLASS` (`special-class.jpg`)
  4. `HIZBUL QUR'AN` (`hizbul-quran.jpg`)
  5. `KNOWLEDGE COURT` (`knowledge-court.jpg`)
  6. `LIBRARY` (`library.jpg`)
  7. `KUTHUB KHANA` (`kuthub-khana.jpg`)
  8. `ARABIC CALLIGRAPHY` (`calligraphy.jpg`)
  9. `LITERARY VENUES` (`literary-venues.jpg`)
- Standard `.custom-footer`.

### 4.3 Manhaj Festival (`Manhajul-fest.html`)
- Top green bar + Main white sticky navbar (`Alif Gallery` included in Festival dropdown).
- Hero: gradient `#059669` -> `#10b981`, `min-height: 60vh`, `padding: 40px 20px`, bottom radius `20px` (`<=768px`). `Alif 2k26` in `Pacifico` `44.8px` (`<=768px`), subtitle `manhaj art fiesta` (`#d1fae5` uppercase), white pill CTA `Check Results` (`radius: 50px`, `padding: 14px 35px`, `#059669` text).
- About Fest (`#about`): `ABOUT Fest`, `.slide-scroll` paragraph, 2x2 photo grid (`festhome1.png`–`festhome4.png`, `height: 150px`, `radius: 20px`, `gap: 20px`).
- Counter Card: white card `radius: 20px`, `padding: 40px 20px`, `shadow-md`, 1-col on mobile (`gap: 20px`): `2` `Days`, `1` `Stages`, `70` `programs` (`48px` `#059669`).
- Entertainment (`#entertainment`): `WHAT IS WAITING FOR YOU?`, subtitle, 2 cards (`ART FIGHT` / `Creative Arts` with 12 checklist items; `STAGE EVENTS` / `Stage Performances` with 10 checklist items; `180px` gradient header `#d1fae5` -> `#e2e8f0`, `#059669` icon+label).
- Results (`#results`): `Check Results`, search bar (`border-radius: 50px`, live dropdown filter across `filteredData`), two bottom-sheet triggers (`Category`, `Item`, `radius: 12px`, `padding: 16px 20px`), `imageDisplay` preview + `Download Result` pill button, `Open Alif Gallery` button (`#ffffff` bg, `1px solid #10b981`).
  - *Note*: Live server currently returns 404 for all 70 `Results/*.png` files, so `verifyImagesAndInit()` yields `"No Results Uploaded Yet"` (`UNVERIFIED` live result PNG artwork). In UI_ONLY mode, we should mirror `verifyImagesAndInit()` / allow checking or show the exact `"No Results Uploaded Yet"` state & fallback placeholder if no result images exist, or bundle/mock cleanly per `BACKEND: UI_ONLY` (marked in Plan for confirmation).
- Standard `.custom-footer`.

### 4.4 Alif Gallery (`alif-gallery.html`)
- Full-height flex layout (`h-screen flex-col`):
  - Fixed top header (`bg-brand-green` `#0e9f6e`, `py-4 px-4`, centered): `Alif Gallery`, `Explore event photos and memorable moments`, dynamic folder pills (`Alif 5.0` unlocked; `Alif 4.0`, `Alif 3.0`, `Alif 2.0` prompt password `"msa"` with alert `"Incorrect Password! Access Denied."`), `← Back to Manhaj Festival` white pill button.
  - Scrollable main area: `grid-cols-4` on mobile (`gap: 6px`), square photo cards loading from GitHub raw (`https://raw.githubusercontent.com/shamil-ai/Grs/main/gallery.json`), per-card download button, full-screen dark lightbox (`bg-black/95`) with swipe left/right, `X / N` counter, `Download Photo` pill, prev/next buttons, and standard `.custom-footer` below grid.

### 4.5 Admission Form (`admission.html`)
- Top green bar + simplified navbar (`Home`, `Projects`, `Manhaj Festival`, `Admission Form`, `Contact Us`).
- Background `#f4f4f9`, centered white `.form-container` (`max-width: 700px`, `padding: 40px 30px`, `radius: 20px`, `border: 1px solid #e2e8f0`).
- H2 `ADMISSION 2026-27` (`#059669` bold uppercase).
- 4 numbered sections:
  1. `1. Student Details`: Full Name *, Date of Birth *, Passport Size Photo (Optional)
  2. `2. Academic Details`: Select Class * (`8th Standard`, `9th Standard`, `11th Standard (Plus One)`), Previous Qualification * (`E.g., 7th Passed / 10th Passed`)
  3. `3. Family & Contact Details`: Father's Name *, Mother's Name *, Phone Number *, WhatsApp Number, Residential Address *
  4. `4. Create Portal Account`: Email Address * (Used for Login & Alerts), Create a Password * (For Portal Login)
- Submit button: `Complete Registration` -> saves student (`regNo: "MHD26A" + 4 digits`, `admNo: "MH2026" + 4 digits`) to local storage; checks duplicate email (`"This email is already registered! Please go to Candidate Login."`); shows `"Registration Successful!\nAn email confirmation has been sent.\nPlease login using your Email and Password."` -> navigates to `login-candidate.html`.
- Compact `.custom-footer`: `© 2026 Al Manhajul Hidaya Da'wa Campus | All Rights Reserved`.

### 4.6 Candidate Login (`login-candidate.html`)
- Top green bar (`MANHAJUL HIDAYA` + `Home` link).
- Centered card (`radius: 20px`, `shadow: 0 10px 25px rgba(0,0,0,0.1)`). Note: `.login-video-container` has `d-none d-md-block` so on mobile (`<768px`) only the form card is shown; on tablet/desktop (`>=768px`) left side shows `manhajul.webm` with `STUDENT PORTAL` overlay!
- Form: `Applicant` pale-green pill badge, `Candidate Login` (`24px` bold `#059669`), Email Address * + Password * icon-prefixed inputs (`#f1f5f9` bg, `radius: 10px`), `Login Securely` button, `New Candidate? Register Here` link.
- Auth logic: checks local registered students -> sets current logged-in student -> navigates to `candidate-dashboard.html`; on failure alerts `"Invalid Email or Password! Please check your details or Register first."`.
- Compact `.custom-footer`: `© 2026 Al Manhajul Hidaya Da'wa Campus`.

### 4.7 Candidate Dashboard (`candidate-dashboard.html`)
- Top green bar (`MANHAJUL HIDAYA` + red `Logout` button `#ef4444`).
- Sticky white header: `caligraphy-dars-g.png` + green `Active Student` badge (`#28a745`).
- Profile Card (`radius: 16px`):
  - Top gradient (`#e0f2fe` -> `#f0fdf4`): `100x100` circular avatar (`logo.png` or uploaded photo), uppercase bold student name, email & phone rows with green icons.
  - Banner (`#065f46` -> `#0284c7`): Course title, `Academic Session 2026-27`, translucent pill `Reg ID: ... | Adm No: ...`.
  - Meta Grid (1 col on `<=768px`, 2 cols on `>768px`): Father's Name, Mother's Name, Qualification, WhatsApp, Campus (`Nediyiruppu`), Fee Status (`Verified` green).
- Announcement Card (`#eef2ff` bg, `#c7d2fe` border): `Important Announcement`, `Print / Save ID Details` blue button (`#007bff`).
- 2x2 Services Grid: `Syllabus` -> `manhaj-projects.html`, `Fest Results` -> `Manhajul-fest.html#results`, `Help / Support` -> `contact.html`, `Assignments` -> dialog `'No pending assignments.'`.

### 4.8 Contact Us (`contact.html`)
- Top green bar + white sticky navbar (4 links: `Home`, `Manhaj Projects`, `Admission Form`, `Contact Us`).
- Hero video banner (`32vh` on `<=600px`, `38vh` >600px): `manhajul.webm`, `rgba(15,23,42,0.6)` scrim, `CONTACT US` heading.
- Floating card (`.grid-wrapper`, `margin-top: -30px` on `<=600px`, `radius: 20px`, `shadow-lg`, `padding: 20px` on `<=600px`): `Get In Touch` with green `40x3.5px` underline, 4 floating-label inputs (`Name *`, `Email Address *`, `Phone Number *`, `Message / Enquiry *`), `Send Message` button with paper-plane icon (600ms delay -> saves locally -> `"Thank you! Your message has been sent successfully."`), followed by embedded Google Maps card (`min-height: 350px`, `radius: 12px`, `UNVERIFIED` live map tile rendering offline; rendered via WebView/interactive map fallback).
- 3 Info Cards (1 col on `<=600px`): `Our Location` (`NEDIYIRUPPU, MALAPPURAM, KERALA 673638`), `Email Us` (`manhajulhidayacm@gmail.com`), `Call Us` (`+91 98955 80156`).
- Compact `.custom-footer` (`caligraphy-dars-w.png`, description, 4 links, address/phone/email, copyright).

---

## 5. Motion & Interaction Table

| Element / Trigger | Effect | Duration | Delay | Easing | Start -> End |
|---|---|---|---|---|---|
| Hero content (Home load) | Fade + slide up (`.animate-fade-in`) | `1000ms` | `0ms` | `ease-out` | `opacity: 0, ty: 20px` -> `opacity: 1, ty: 0` |
| Scroll sections (`.scroll-animate`) | IntersectionObserver (`threshold: 0.15`) fade + translate/scale | `800ms` | `0ms` | `cubic-bezier(0.25, 0.46, 0.45, 0.94)` | `opacity: 0`, `slide-up: ty 40`, `slide-left: tx -40`, `slide-right: tx 40`, `scale-up: 0.95` -> `opacity: 1, t: 0, scale: 1` |
| Character scroll reveal (`.slide-scroll`) | Per-char opacity driven by scroll position (`90vh` to `25vh`) | `150ms` per char | `0ms` | `ease-out` | `opacity: 0.1` -> `opacity: 1.0` |
| Home counters (`.counter-val`) | On 30% visible: `target / 40` increments every `30ms` (~1200ms) | `~1200ms` | `0ms` | linear step | `0` -> `100+`, `50+`, `2+`, `14+` |
| Fest counters | On 30% visible: `target / 30` increments every `40ms` (~1200ms) | `~1200ms` | `0ms` | linear step | `0` -> `2`, `1`, `70` |
| Testimonial slider | Auto-advance every `5000ms`; slide fade-in | `500ms` (`5000ms` interval) | `0ms` | `ease` | `opacity: 0, ty: 20px` -> `opacity: 1, ty: 0`; dot width `10px` -> `20px` (`300ms`) |
| Cards / Buttons hover/tap | Translate Y `-2px` to `-6px`, scale `0.98`/`1.05`/`1.1` | `200–400ms` | `0ms` | `ease` / `cubic-bezier(0.16, 1, 0.3, 1)` | Subtle elevation & press feedback |
| Fest Bottom Sheet (`.bottom-sheet`) | Slide up from bottom + backdrop blur fade | `400ms` (overlay `300ms`) | `0ms` | `cubic-bezier(0.175, 0.885, 0.32, 1.1)` | `bottom: -100%` -> `bottom: 0`; overlay `opacity: 0` -> `1` |
| AI Chatbot Window | Toggle show/hide; typing indicator 3-dot bounce (`1400ms` loop, `0/200/400ms` stagger); bot reply delay | `500ms` reply delay | `0/200/400ms` dots | `ease` | Dot `ty: 0, opacity: 0.4` -> `ty: -4px, opacity: 1` |
| Scroll to top button | Smooth scroll to `y = 0` | Smooth | `0ms` | Native smooth | Current offset -> `0` |

---

## 6. Asset Inventory

| Asset Path | File Size | Dimensions | Where Used | Status |
|---|---|---|---|---|
| `assets/main/main/manhajul.webm` | 22,700,076 B | Video | Home hero background, Login desktop left pane, Contact hero banner | Verified (reused) |
| `assets/main/main/caligraphy-dars-g.png` | 842,591 B | `3264x439` | Main white navbar logo across all pages | Verified (reused) |
| `assets/main/main/caligraphy-dars-w.png` | 119,418 B | `1278x172` | Dark footer calligraphy logo | Verified (reused) |
| `assets/main/main/usthad.jpg` | 109,145 B | `1280x1280` | Home Director section | Verified (reused) |
| `assets/main/main/dars.jpg` | 50,143 B | `635x633` | Home About Us section | Verified (reused) |
| `assets/main/main/logo.png` | 641,468 B | `3264x3264` | Footer emblem (fallback from 404 `Logo-w.png`), Dashboard default avatar, App launcher icon | Verified (downloaded from live site) |
| `assets/main/main/Logo-b.png` / `assets/Logo-w.png` | - | - | Mentioned in meta/footer HTML, HTTP 404 on live server | `UNVERIFIED` (missing on server; footer falls back to `logo.png`) |
| `assets/main/festhome/festhome1.png`–`4.png` | 5.4MB–9.1MB | `3264x2641` | Fest About 2x2 gallery | Verified (downloaded) |
| `assets/main/projects/sabq.jpg` | 69,658 B | `1280x720` | Projects Card 1 | Verified (downloaded) |
| `assets/main/projects/quran.jpg` | 101,103 B | `960x1280` | Projects Card 2 | Verified (downloaded) |
| `assets/main/projects/special-class.jpg` | 130,789 B | `960x1280` | Projects Card 3 | Verified (downloaded) |
| `assets/main/projects/hizbul-quran.jpg` | 264,743 B | `960x1280` | Projects Card 4 | Verified (downloaded) |
| `assets/main/projects/knowledge-court.jpg` | 129,020 B | `960x1280` | Projects Card 5 | Verified (downloaded) |
| `assets/main/projects/library.jpg` | 515,849 B | `775x720` | Projects Card 6 | Verified (downloaded) |
| `assets/main/projects/kuthub-khana.jpg` | 192,141 B | `754x720` | Projects Card 7 | Verified (downloaded) |
| `assets/main/projects/calligraphy.jpg` | 100,285 B | `1280x960` | Projects Card 8 | Verified (downloaded) |
| `assets/main/projects/literary-venues.jpg` | 147,868 B | `960x1280` | Projects Card 9 | Verified (downloaded) |
| `assets/fonts/Poppins-{300..700}.ttf` | ~152KB each | Font | All UI text | Verified (downloaded) |
| `assets/fonts/Pacifico-400.ttf` | 170,436 B | Font | Fest hero title `Alif 2k26` | Verified (downloaded) |
| `assets/fonts/NotoSansMalayalam-{400..700}.ttf` | ~105KB each | Font | Malayalam strings & AI chatbot | Verified (downloaded) |
| `Results/**/*.png` (70 paths in `Manhajul-fest.js`) | - | - | Fest Check Results preview | `UNVERIFIED` (0/70 exist on live server; all return 404) |
| `docs/reference/*.png` | - | - | Visual reference screenshots at 390px | `UNVERIFIED` (no browser/Chromium available in Termux) |
