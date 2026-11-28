# Manhajul Hidaya — Flutter Mobile & Web App

Pixel-accurate Flutter clone of **https://manhajulhidaya.vercel.app/** (`com.grafyxora.manhaj`).

---

## Phone-Only Build & Download (Termux -> GitHub Actions)

Because Flutter and Android SDK do not run directly inside Termux on a phone, **GitHub Actions** builds the Android APK and Flutter Web bundle automatically when you push to `main`.

### 1. Create a GitHub Repository
1. Open **github.com** in your phone browser and create a new repository (e.g. `manhajul-hidaya-app`).
2. Keep it empty (do not add a README or `.gitignore` on GitHub).

### 2. Push From Termux
Run these commands inside `/storage/emulated/0/agyapk`:

```bash
cd /storage/emulated/0/agyapk
git init -b main
git add .
git commit -m "Initial Manhajul Hidaya Flutter app"
git remote add origin https://github.com/<YOUR_USERNAME>/<YOUR_REPO>.git
git push -u origin main
```

*(When prompted for a password by GitHub, paste a GitHub Personal Access Token with `repo` and `workflow` scopes.)*

### 3. Download the APK
1. Open your repository on **github.com** and tap the **Actions** tab.
2. Open the latest **Build Flutter APK & Web** workflow run (green checkmark once finished).
3. Scroll down to **Artifacts** and tap **manhajul-hidaya-release-apk** to download the `.zip`, extract `app-release.apk`, and install it on Android.

---

## iOS Options (Without a Mac)

1. **Safari "Add to Home Screen" (PWA / Flutter Web)**:
   - Deploy the `manhajul-hidaya-web` artifact (from GitHub Actions) to Vercel, Netlify, or GitHub Pages.
   - Open the deployed URL in **Safari** on iPhone/iPad -> tap **Share** -> **Add to Home Screen**.
2. **Native `.ipa` via Codemagic**:
   - Connect this same GitHub repository to **Codemagic** (cloud macOS runners).
   - Sign in with an active **Apple Developer Program** account ($99/year) in Codemagic to build and distribute a signed iOS `.ipa` via TestFlight or App Store.
# App
