# Site Map — Manhajul Hidaya (`https://manhajulhidaya.vercel.app/`)

Captured from live site HTML, CSS, and JS files in `docs/source_dump/`.
Note: `sitemap.xml`, `robots.txt`, `manifest.json`, and `site.webmanifest` all returned HTTP 404 on the live server.

## 1. Discovered Pages (8 HTML Pages)

| # | Route / File | Page Title | Lang | Navigation Entry Points | Anchors / Sub-routes |
|---|---|---|---|---|---|
| 1 | `index.html` | `Manhajul Hidaya \| Manhaj Festival (Alif 2k26)` | `ml` | App root (`/`), Brand logo, Navbar `Home`, Footer `Home` | `#about` (About Us section), `#` (Colleges footer placeholder) |
| 2 | `manhaj-projects.html` | `Manhaj Projects - Manhajul Hidaya \| Islamic Academy Kerala` | `ml` | Navbar `Manhaj Projects`, Home Green Card arrow, Footer `Projects`, Dashboard `Syllabus` | `#` (Colleges footer placeholder) |
| 3 | `Manhajul-fest.html` | `Manhaj Fest (Alif 2k26) \| Manhajul Hidaya Islamic Academy` | `en` | Navbar `Manhaj Festival` dropdown (`Alif 2k26 (Home)`), Home Light Card arrow, Footer `Events` | `#` (top), `#about` (ABOUT Fest), `#programs` (in navbar link from home/projects; note section id on fest page is `#entertainment`), `#entertainment` (WHAT IS WAITING FOR YOU?), `#results` (Check Results) |
| 4 | `alif-gallery.html` | `Alif Gallery - Manhajul Hidaya \| Event Photos` | `en` | `Manhajul-fest.html` dropdown `Alif Gallery`, `Open Alif Gallery` button, Fest footer `Gallery` | Dynamic folder tabs (`alif-5-0`, `alif-4-0`, `alif-3-0`, `alif-2-0`), Lightbox modal |
| 5 | `admission.html` | `Manhajul Hidaya Admission Form \| Apply Now` | `ml` | Top green bar `Login/Register` -> `Registration`, Navbar `Admission Form`, Home `Join Now`, Home News `Admission Details`, Login `Register Here`, Contact footer `Admissions` | Submits to local storage + EmailJS -> redirects to `login-candidate.html` |
| 6 | `login-candidate.html` | `Candidate Login \| Manhajul Hidaya` | `ml` | Top green bar `Login/Register` -> `Login`, Admission redirect, Dashboard auth guard / Logout | Authenticates against local storage -> redirects to `candidate-dashboard.html` |
| 7 | `candidate-dashboard.html` | `Candidate Dashboard \| Manhajul Hidaya` | `ml` | Successful login on `login-candidate.html` | `Print / Save ID Details`, Quick Actions (`Syllabus` -> `manhaj-projects.html`, `Fest Results` -> `Manhajul-fest.html#results`, `Help / Support` -> `contact.html`, `Assignments` -> alert `'No pending assignments.'`) |
| 8 | `contact.html` | `ബന്ധപ്പെടുക - മൻഹജുൽ ഹിദായ \| Contact Manhajul Hidaya` | `ml` | Navbar `Contact Us`, Home CTA `Contact Us`, Footer `Contact Us`, Dashboard `Help / Support` | Embedded Google Maps iframe (`Nediyiruppu, Malappuram, Kerala`), Enquiry form (local storage) |

## 2. Navigation Structure Across Pages

### 2.1 Top Green Utility Bar (`.top-navbar-green`)
- **Home (`index.html`)**:
  - Left: `MANHAJUL HIDAYA`
  - Center: Social icons — YouTube (`https://www.youtube.com/@manhajulhidaya`), Instagram (`https://www.instagram.com/manhajulhidaya`), Facebook (`https://www.facebook.com/manhajulhidaya`)
  - Right: `Login/Register` dropdown -> **Candidate**: `Login` (`login-candidate.html`), `Registration` (`admission.html`)
- **Manhaj Projects (`manhaj-projects.html`)**:
  - Left: `Manhajul Hidaya`
  - Right: YouTube (`https://youtube.com/@manhajulhidaya2?si=eXE_l7JYoqZ1WS6E`), Instagram (`https://www.instagram.com/manhajul_hidaya?igsh=emo2cWhvd3kydGho`)
- **Manhaj Festival (`Manhajul-fest.html`)**:
  - Left: `Manhajul Hidaya`
  - Right: YouTube (`Manhajul-fest.html#`), Instagram (`Manhajul-fest.html#`)
- **Admission (`admission.html`) & Contact (`contact.html`)**:
  - Left: `Manhajul Hidaya`
  - Right: YouTube (`#`), Instagram (`#`)
- **Candidate Login (`login-candidate.html`)**:
  - Left: `MANHAJUL HIDAYA`
  - Right: `<i class="fas fa-home"></i> Home` (`index.html`)
- **Candidate Dashboard (`candidate-dashboard.html`)**:
  - Left: `MANHAJUL HIDAYA`
  - Right: `Logout` button (confirm dialog -> clears session -> `login-candidate.html`)
- **Alif Gallery (`alif-gallery.html`)**:
  - Uses custom emerald header with title `Alif Gallery`, subtitle, folder tabs, and `← Back to Manhaj Festival` (`Manhajul-fest.html`) button (no top green bar or main navbar).

### 2.2 Main White Sticky Navbar (`.main-navbar`)
- Brand logo (`main/main/caligraphy-dars-g.png`) -> `index.html`
- **Home (`index.html`) / Projects (`manhaj-projects.html`)**:
  - `Home` (`index.html`)
  - `Manhaj Projects` (`manhaj-projects.html`)
  - `Manhaj Festival` dropdown:
    - `Alif 2k26 (Home)` (`Manhajul-fest.html`)
    - `ABOUT Fest` (`Manhajul-fest.html#about`)
    - `WHAT IS WAITING FOR YOU?` (`Manhajul-fest.html#programs` on Home/Projects; `#entertainment` on Fest page)
    - `Check Results` (`Manhajul-fest.html#results`)
    - *(Fest page dropdown also adds `Alif Gallery` -> `alif-gallery.html`)*
  - `Admission Form` (`admission.html`)
  - `Contact Us` (`contact.html`)
- **Admission (`admission.html`)**:
  - `Home`, `Projects` (`manhaj-projects.html`), `Manhaj Festival` (`Manhajul-fest.html`), `Admission Form`, `Contact Us`
- **Contact (`contact.html`)**:
  - `Home`, `Manhaj Projects`, `Admission Form`, `Contact Us` *(no Manhaj Festival item)*

## 3. External Links & Integrations

| Type | Target URL / Action | Where Used |
|---|---|---|
| YouTube (Home) | `https://www.youtube.com/@manhajulhidaya` | `index.html` top bar & footer |
| YouTube (Projects) | `https://youtube.com/@manhajulhidaya2?si=eXE_l7JYoqZ1WS6E` | `manhaj-projects.html` top bar & footer |
| Instagram (Home) | `https://www.instagram.com/manhajulhidaya` | `index.html` top bar & footer |
| Instagram (Projects) | `https://www.instagram.com/manhajul_hidaya?igsh=emo2cWhvd3kydGho` | `manhaj-projects.html` top bar & footer |
| Facebook (Home) | `https://www.facebook.com/manhajulhidaya` | `index.html` top bar & footer |
| WhatsApp FAB | `https://wa.me/919895580156` | `index.html` floating action button |
| Phone Call | `tel:+919895580156` | Footer across pages |
| Email | `mailto:manhajulhidayacm@gmail.com` | Footer across pages |
| Google Maps Embed | `https://maps.google.com/maps?q=Nediyiruppu,+Malappuram,+Kerala&t=&z=13&ie=UTF8&iwloc=&output=embed` | `contact.html` |
| Gallery JSON Feed | `https://raw.githubusercontent.com/shamil-ai/Grs/main/gallery.json` | `alif-gallery.js` |
| Gallery Photos CDN | `https://raw.githubusercontent.com/shamil-ai/Grs/main/<folder>/<file>` | `alif-gallery.js` |
| EmailJS | `emailjs.init("7DQZMgpyL61jLesWX")`, service `service_5z5t3m8`, template `template_xd3va49` | `admission.js` (note: `BACKEND: UI_ONLY` uses local dummy logic in app) |
