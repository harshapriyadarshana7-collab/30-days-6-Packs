# CoreSculpt 30 – Android app

A native Android project that runs the CoreSculpt 30 app (`app/src/main/assets/www/index.html`) full-screen in a WebView.

- 30-day progress is saved on the phone.
- The back button closes pop-ups first, then goes back to the Dashboard, then exits the app.
- The Tanita PDF upload opens the Android file picker.
- APKs built by the GitHub workflow work offline, because Tailwind, Font Awesome and the Inter font are bundled into the APK.

## Ab roller track (dual-wheel elbow-support roller)

| Days  | Ab roller work |
|-------|----------------|
| 1–5   | Kneeling half rollout, 3×6 |
| 6–10  | Kneeling half rollout, 3×8 |
| 11–15 | Kneeling full rollout, 3×8 |
| 16–20 | Full rollout 3×10, plus diagonal oblique rollout 2×5 per side |
| 21–25 | 2-second pause rollout 3×8, plus oblique rollout 3×6 per side |
| 26–30 | 2-second pause rollout 3×10, plus oblique rollout 3×6 per side |

Each exercise has its own animated demo and form cues.

## Option A: build the APK on GitHub (no tools on your PC)

1. Create a new GitHub repository and upload this whole folder, including the `.github` folder.
2. Open the repository's **Actions** tab. Choose **Build Android APK**, then **Run workflow**. Every push to `main` also runs it.
3. Wait about 3–5 minutes. Open the finished run and download the **CoreSculpt30-apk** artifact (a zip file).
4. Unzip it, copy `app-debug.apk` to your phone and open it. Allow **Install unknown apps** when Android asks.

## Option B: build with Android Studio

1. Install Android Studio. Choose **File → Open** and select this folder.
2. Optional, for offline fonts and icons: run `bash scripts/vendor-web-assets.sh` in Git Bash first.
3. Choose **Build → Build App Bundle(s) / APK(s) → Build APK(s)**, or press **Run** with your phone connected.

If you skip step 2, the app still works. It loads the styles from the internet on first launch and caches them after that.

## Editing the app

All the content and logic are in `app/src/main/assets/www/index.html`. Edit that file and rebuild the APK.
