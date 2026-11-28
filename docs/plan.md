# Implementation Plan — Manhajul Hidaya Flutter App

**App Name:** `Manhajul Hidaya`  
**Package ID:** `com.grafyxora.manhaj`  
**Content Rights:** `ORIGINAL`  
**Backend Mode:** `UI_ONLY` (local dummy logic via `shared_preferences` + in-memory knowledge base matching exact site strings, validation, and alerts)  
**Languages:** Malayalam + English (exactly as on `https://manhajulhidaya.vercel.app/`)

---

## 1. Screens (`lib/screens/`) — 1:1 Mirror of All 8 Site Pages

| Screen File | Source Page | Key Sections & Behavior |
|---|---|---|
| `home_screen.dart` | `index.html` | Top green bar (`Login/Register` dropdown -> Candidate `Login` / `Registration`), sticky white navbar + collapsible menu drawer, full-bleed `manhajul.webm` hero (`Read More` -> scroll to `#about`, unmute on tap + mute toggle), overlapping `Manhaj Projects` & `Manhaj Festival` cards, Director section (`usthad.jpg`), Admission `Join Now` banner, About Us (`#about`, `dars.jpg`), 4-stat animated counter grid (`100+`, `50+`, `2+`, `14+`), auto-rotating 2-slide Testimonial carousel, News section (`04 May`), dark CTA banner, Footer, Floating WhatsApp FAB + Malayalam AI Assistant bubble & chat window |
| `projects_screen.dart` | `manhaj-projects.html` | Top green bar, sticky navbar, green gradient banner (`MANHAJ PROJECTS`), 9 project cards (`SABQ` through `LITERARY VENUES`) with 220px cover photos & green 40px underline, Footer |
| `fest_screen.dart` | `Manhajul-fest.html` | Top green bar, sticky navbar (with `Alif Gallery` in Festival dropdown), `Alif 2k26` (`Pacifico`) hero + `Check Results` pill button, `ABOUT Fest` (`#about`) + 2x2 photo grid (`festhome1–4.png`), 3-stat counter card (`2` Days, `1` Stages, `70` programs), `WHAT IS WAITING FOR YOU?` (`#entertainment`/`#programs`) with `ART FIGHT` (12 items) & `STAGE EVENTS` (10 items), `Check Results` (`#results`) with live search dropdown + animated Category/Item bottom sheets + `Open Alif Gallery` button, Footer |
| `alif_gallery_screen.dart` | `alif-gallery.html` | Emerald `#0e9f6e` header, dynamic folder pills fetched from `gallery.json` (`Alif 5.0` open; `Alif 4.0`/`3.0`/`2.0` prompt password `"msa"`), `← Back to Manhaj Festival` button, 4-column mobile thumbnail grid, per-photo download/open, full-screen swipeable lightbox with counter & prev/next controls, Footer |
| `admission_screen.dart` | `admission.html` | Top green bar, navbar, `#f4f4f9` wrapper, `ADMISSION 2026-27` 4-section form (`Student Details` incl. optional photo picker, `Academic Details` with class dropdown `8th/9th/11th`, `Family & Contact Details`, `Create Portal Account`), duplicate-email check & local persistence generating `MHD26Axxxx` / `MH2026xxxx`, exact success alert & redirect to `login-candidate`, compact Footer |
| `login_candidate_screen.dart` | `login-candidate.html` | Top green bar with `Home` button, centered card (`d-none d-md-block` left video on >=768px), `Applicant` pill badge, `Candidate Login`, icon-prefixed Email & Password inputs, `Login Securely` button verifying against `shared_preferences` registered students (plus seeded demo account optional or exact error `"Invalid Email or Password! Please check your details or Register first."`), `Register Here` link, compact Footer |
| `candidate_dashboard_screen.dart` | `candidate-dashboard.html` | Auth guard redirecting if not logged in, top green bar with red `Logout` button (confirm dialog), sticky dashboard header with `Active Student` badge, profile card (gradient top + circular avatar + blue-green banner with Course, `Reg ID`, `Adm No` + 6-item meta grid), `Important Announcement` card (`Print / Save ID Details` dialog/summary), 2x2 quick action cards (`Syllabus`, `Fest Results`, `Help / Support`, `Assignments` -> `'No pending assignments.'`) |
| `contact_screen.dart` | `contact.html` | Top green bar, 4-item navbar, `manhajul.webm` hero (`CONTACT US`), floating card (`Get In Touch` floating-label form with 600ms send animation & local persistence + embedded Google Maps WebView/fallback), 3 contact info cards (`Our Location`, `Email Us`, `Call Us`), compact Footer |

---

## 2. Reusable Widgets (`lib/widgets/`)

1. `nav_bar.dart`: Top green utility bar (`.top-navbar-green`, adapts social links & Login/Register dropdown vs Home/Logout per page) + sticky white `.main-navbar` with `caligraphy-dars-g.png` and hamburger toggle.
2. `nav_drawer.dart`: Smoothly expanding mobile menu panel mirroring Bootstrap `.navbar-collapse` (with expandable `Manhaj Festival` submenu) so it expands inline below the white navbar identically to the live site.
3. `hero_video.dart`: Reusable `manhajul.webm` background `VideoPlayer` (`BoxFit.cover`, loop, muted autoplay, optional unmute-on-tap + `#muteBtn` toggle, scrim overlay, and centered overlay content).
4. `director_card.dart`: Director image + `DIRECTOR` eyebrow + `ALI ABDUNOOR BUKHARI POOKKOTTUR` + scroll-driven `.slide-scroll` character reveal text.
5. `stats_row.dart`: Scroll-triggered animated counter grid supporting both Home dark counters (`100+`, `50+`, `2+`, `14+`) and Fest white card counters (`2`, `1`, `70`).
6. `testimonial_slider.dart`: 5-second auto-advancing quote slider with fade/slide transition and pill-expanding dot indicators.
7. `news_card.dart`: Green left-bordered news card with `04 / May` pale-green date badge + `Admission Details` yellow CTA.
8. `cta_banner.dart`: Reusable banner widget for both the green `Admission Form` / `Join Now` card and the dark `Get better opinion from our expert team.` / `Contact Us` bar.
9. `footer.dart`: Standard dark `#0f172a` footer (`logo.png` 80px emblem, `caligraphy-dars-w.png` 180px calligraphy, description, page-specific links, Nediyiruppu address, `tel:` & `mailto:` links, copyright, social icons, scroll-to-top button) + compact variant for Admission/Login.
10. `whatsapp_fab.dart`: `#25d366` circular `55x55` button launching `https://wa.me/919895580156`.
11. `chat_assistant.dart`: `#059669`->`#10b981` `60x60` circular bot FAB + animated Malayalam chat modal matching `.ai-chat-window`, quick suggestion chips, 3-dot typing indicator (`1400ms` cycle), `500ms` reply delay, and Dart port of `questions.js` + condensed 42 intents from `All questions` + `auto_website_brain.js` fuzzy Levenshtein matching.
12. `forms.dart`: Reusable styled form inputs (`.input-group-custom` boxed style for Admission, icon-prefixed `#f1f5f9` inputs for Login, and floating-label outline inputs for Contact) + yellow/green primary buttons.
13. `result_checker.dart`: Fest `Check Results` search bar + dropdown + Category/Item animated bottom sheets + result preview & fallback.

---

## 3. Navigation Map (`go_router` in `lib/router.dart`)

- `/` (and `/index.html`) -> `HomeScreen` (supports `?section=about`)
- `/manhaj-projects.html` -> `ProjectsScreen`
- `/Manhajul-fest.html` -> `FestScreen` (supports `?section=about|programs|entertainment|results`)
- `/alif-gallery.html` -> `AlifGalleryScreen`
- `/admission.html` -> `AdmissionScreen`
- `/login-candidate.html` -> `LoginCandidateScreen`
- `/candidate-dashboard.html` -> `CandidateDashboardScreen`
- `/contact.html` -> `ContactScreen`

---

## 4. Theme Tokens (`lib/theme/`)

All values strictly sourced from `docs/design_spec.md`:
- `app_colors.dart`: `primaryGreen (#059669)`, `lightGreen (#10B981)`, `brandGreenGallery (#0E9F6E)`, `paleGreen (#D1FAE5)`, `bgLight (#F8FAFC)`, `bgAdmission (#F4F4F9)`, `bgDashboard (#F4F7FA)`, `white (#FFFFFF)`, `textDark (#0F172A)`, `textMuted (#64748B)`, `yellowGold (#F4C542)`, `yellowHover (#FFD659)`, `eyebrowAmber (#B45309)`, `darkSlate (#1E293B)`, `borderSlate200 (#E2E8F0)`, `borderSlate300 (#CBD5E1)`, `slate100 (#F1F5F9)`, `slate400 (#94A3B8)`, `footerText (#E2E8F0)`, `footerMuted (#CBD5E1)`, `whatsappGreen (#25D366)`, `logoutRed (#EF4444)`, `badgeSuccess (#28A745)`.
- `app_text_styles.dart`: `Poppins` primary font family, `Pacifico` for `Alif 2k26` hero, `fontFamilyFallback: ['NotoSansMalayalam']` on text styles so Malayalam glyphs render crisply without tofu boxes.
- `app_spacing.dart`: Breakpoint helpers (`<=480`, `<=600`, `<=768`, `<=991`), CSS `clamp()` evaluators matching viewport width, radii (`12`, `20`, `8`, `50`), box shadows (`shadowSm`, `shadowMd`, `shadowLg`).
- `app_theme.dart`: `ThemeData(useMaterial3: false)` with `splashColor: Colors.transparent`, `highlightColor: Colors.transparent`, `fontFamily: 'Poppins'`, `scaffoldBackgroundColor: AppColors.bgLight`, zero Material ripple leakage.

---

## 5. Dependencies (`pubspec.yaml` — Exact Versions)

```yaml
dependencies:
  flutter:
    sdk: flutter
  go_router: 14.2.7
  video_player: 2.9.2
  url_launcher: 6.3.1
  font_awesome_flutter: 10.7.0
  shared_preferences: 2.3.2
  image_picker: 1.1.2
  http: 1.2.2
  webview_flutter: 4.9.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: 4.0.0
  flutter_launcher_icons: 0.14.1
  flutter_native_splash: 2.4.1
```

*(Note: Versions chosen for compatibility with current `flutter-action` `stable` channel; `video_player_web` is bundled transitively by `video_player` for `flutter build web --release`. Please confirm if you'd like any version adjusted or `webview_flutter` kept for the Contact Us Google Maps iframe.)*

---

## 6. Asset & Font Declarations

- **Assets**:
  - `assets/main/main/` (`caligraphy-dars-g.png`, `caligraphy-dars-w.png`, `dars.jpg`, `logo.png`, `manhajul.webm`, `usthad.jpg`)
  - `assets/main/festhome/` (`festhome1.png`–`festhome4.png`)
  - `assets/main/projects/` (all 9 `.jpg` files)
  - `assets/icon/app_icon.png` (copied from `assets/main/main/logo.png`, 3264x3264)
- **Fonts (`assets/fonts/`)**:
  - `Poppins` (weights 300, 400, 500, 600, 700)
  - `Pacifico` (weight 400)
  - `NotoSansMalayalam` (weights 400, 500, 600, 700)

---

## 7. Animation Approach

- **Hero Load Fade-In**: `AnimationController` (`1000ms`, `Curves.easeOut`) fading `0 -> 1` and translating `y: 20 -> 0`.
- **Scroll-Triggered Animations (`.scroll-animate`)**: Reusable `ScrollReveal` widget listening to the page `ScrollController` (checking viewport visibility >= 15%) running `800ms` `Cubic(0.25, 0.46, 0.45, 0.94)` transitions (`slide-up`, `slide-left`, `slide-right`, `scale-up`, `fade-in`).
- **Character Scroll Reveal (`.slide-scroll`)**: `SlideScrollText` widget computing scroll progress between `90%` and `25%` of viewport height and rendering a `Text.rich` with per-character opacity (`0.1` vs `1.0`).
- **Counters**: `Timer.periodic(30ms/40ms)` matching the exact step math (`target / 40` on Home, `target / 30` on Fest) triggered once at 30% visibility.
- **Testimonial Slider**: `Timer.periodic(5000ms)` + `AnimatedSwitcher` (`500ms`) + `AnimatedContainer` (`300ms`) pill dots.
- **Fest Bottom Sheets & Chatbot**: Custom `AnimatedSlide` / modal sheet (`400ms`, `Cubic(0.175, 0.885, 0.32, 1.1)`) and 3-dot staggered typing animation (`1400ms` repeat).

---

## 8. Risks & Mitigations (`UNVERIFIED` Items)

1. **No Browser Reference Screenshots (`docs/reference/`)**: Termux lacks Chromium/Playwright; layout fidelity is verified strictly against downloaded CSS/Bootstrap rules rather than rendered screenshots.
2. **Fest Results (`Results/*.png`) Missing on Live Server**: All 70 result PNG paths return HTTP 404 on `manhajulhidaya.vercel.app`, so live result images are `UNVERIFIED`. Mitigation: implement the exact search + Category/Item bottom-sheet UI and show `"No Results Uploaded Yet"` / fallback preview (or optional local dummy sample result if you prefer).
3. **`Logo-w.png` & `Logo-b.png` Missing on Server**: Both return 404 on the live site; footer falls back to `main/main/logo.png` via `onerror`, which we downloaded and will use consistently.
4. **62 MB `All questions` JS File**: The live site loads a 62 MB generated file (`50,200` variations of `42` unique intents). Shipping 62 MB in `docs/source_dump/` or `assets/` would bloat Git/APK. Mitigation: we extracted all **42 unique intents, keywords, sample questions, and exact Malayalam answers** into `docs/source_dump/all_questions_summary.json` (62 KB) and will ship those exact 42 intents in `lib/data/` (should we also add `docs/source_dump/All questions` to `.gitignore` so `git push` from Termux stays fast and under GitHub's 50 MB file warning?).
5. **`festhome1–4.png` (28 MB total) & `manhajul.webm` (22.7 MB)**: Bundling the original full-resolution assets as requested yields a ~55 MB APK/bundle. Also, `.webm` plays via ExoPlayer on Android and HTML5 `<video>` on Web; on `contact.html` Google Maps `iframe` uses `webview_flutter` on mobile and `url_launcher` / fallback on Web.
