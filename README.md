<div align="center">

<img src="docs/branding/app-icon-rounded.png" alt="Pregnancy Companion app icon" width="96" height="96"/>

# Pregnancy Companion · رفيقة الحمل

**Calm, safe, 100% offline pregnancy workouts in Arabic (RTL) and English (LTR).**  
**تمارين حمل منزلية هادئة وآمنة، تعمل 100% دون إنترنت بالعربية والإنجليزية.**

[![Release v1.0.2](https://img.shields.io/badge/release-v1.0.2-2E7257?style=for-the-badge)](https://github.com/Foxasdf/rafiqat-al-haml/releases/latest)
[![Platform](https://img.shields.io/badge/Android-7.0%2B%20(API%2024%2B)-31463B?style=for-the-badge)](#download--install)
[![Languages](https://img.shields.io/badge/languages-English%20%7C%20العربية-C26C52?style=for-the-badge)](#features)
[![Privacy](https://img.shields.io/badge/INTERNET%20permission-Removed-20543F?style=for-the-badge)](#privacy--zero-internet-proof)
[![Built with Flutter](https://img.shields.io/badge/Flutter-Offline--First-52655A?style=for-the-badge)](#build-from-source)
[![License: GPLv3](https://img.shields.io/badge/License-GPLv3-2E7257?style=for-the-badge)](LICENSE)

[Download APK](https://github.com/Foxasdf/rafiqat-al-haml/releases/latest) · [Screenshots](#screenshots) · [Features](#features) · [Safety Rules](#clinical-safety-filter) · [Support](#-support-the-developer) · [العربية](#-رفيقة-الحمل-ملخص-بالعربية)

</div>

---

## Screenshots

Every screenshot below is captured from the real `v1.0.0` release Android build running on a `1080×2400` device (no mockups or generated UI).

<table>
  <tr>
    <td align="center" width="25%"><img src="docs/screenshots/play-phone/01-language-picker.png" alt="First-launch Arabic and English language picker" width="220"/><br/><sub><b>First-Launch Language Picker</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/play-phone/02-home-en.png" alt="English Home screen for Week 21" width="220"/><br/><sub><b>Weekly Plan (English LTR)</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/play-phone/03-player-en.png" alt="Guided breathing workout player" width="220"/><br/><sub><b>Guided 2D Workout Player</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/play-phone/04-kegel-en.png" alt="Daily pelvic floor trainer" width="220"/><br/><sub><b>Daily Pelvic Floor Trainer</b></sub></td>
  </tr>
  <tr>
    <td align="center" width="25%"><img src="docs/screenshots/play-phone/05-library-en.png" alt="Auto-filtered exercise library" width="220"/><br/><sub><b>75 Auto-Filtered Moves</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/play-phone/06-home-ar.png" alt="Arabic RTL Home screen for Week 21" width="220"/><br/><sub><b>Full Arabic RTL Support</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/play-phone/07-support-en.png" alt="Optional zero-pressure support page" width="220"/><br/><sub><b>Optional Support Page</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/play-phone/08-about-en.png" alt="About Violet Fox Studio and Push More" width="220"/><br/><sub><b>About Violet Fox Studio</b></sub></td>
  </tr>
</table>

---

## Features

- **Bilingual from First Launch (`en` LTR & `ar` RTL):** Prompts for Arabic or English on first startup, with instant switching anytime under **Profile & Settings** — including translated exercise instructions, safety guidance, plan templates, and local reminders.
- **Automatic Gestational Week Tracking:** Computes pregnancy week and trimester locally using the 280-day Naegele rule from your due date (or pre-pregnancy mode) and advances automatically offline.
- **75 Original Pregnancy-Safe Exercises:** Complete Arabic (`exercises_ar.json`) and English (`exercises_en.json`) libraries with 100% metadata parity, step-by-step form cues, breathing cues, and safety tips.
- **Clinical Pre-Exercise Safety Screening:** Onboarding includes an explicit medical disclaimer and a 6-question check inspired by the **Get Active Questionnaire for Pregnancy (GAQ-P)**.
- **Guided Workout Player:** Original parametric 2D maternal pose animations, offline WAV audio cues, gentle haptics, countdown ring, mid-workout *"Ease intensity or swap gentler move"*, and a 1-tap **Stop Signs** warning sheet available everywhere.
- **Daily Pelvic Floor (Kegel) Trainer:** Dedicated 2–4 minute lift & release sessions tailored to beginner, balanced strength, and birth-preparation relaxation.
- **Calm Progress & Daily Check-In:** Track weekly active minutes against a gentle 150-minute reference bar, adapt today's session based on energy (`Low` / `Moderate` / `High`) and soreness areas, and store everything locally in SQLite (Drift).
- **100% Free, Ad-Free, Zero Tracking:** Every workout, safety filter, and reminder stays unlocked. Optional support links include a gentle, dismissible reminder only after completing 3+ workouts (30-day cooldown + permanent *"Don't Remind Me Again"* toggle).

---

## Clinical Safety Filter

Exercises are excluded **automatically** based on your current week and selected discomfort areas — and you can toggle **Show excluded** in the Exercise Library to see why each move is hidden.

| Rule | Trigger | Automatic Behavior |
|---|---|---|
| High-impact & Valsalva | Always | Jumps and breath-holding cues are excluded |
| Prone / deep abdominal twists | All pregnancy weeks | Excluded automatically |
| Direct core flexion (crunches) | Week 13+ | Excluded to protect the abdominal midline |
| Flat supine (lying on back) | Week 16+ | Replaced automatically with seated/standing/side-lying moves |
| Long overhead holds | All pregnancy weeks | Excluded to reduce dizziness risk |
| Asymmetrical pelvic load | Hips or pelvic floor discomfort selected | Switches on symmetrical pelvic protection |

> **Clinical Disclaimer:** This app provides general educational wellness guidance inspired by **ACOG Committee Opinion 804**, **CSEP/SOGC 2019**, **GAQ-P**, and **RCOG** recommendations. It is not a medical device and does not replace individualized advice from your OB-GYN or midwife. Always stop immediately and seek medical care if you experience warning signs.

---

## Privacy & Zero-`INTERNET` Proof

All release APKs explicitly strip `android.permission.INTERNET` via [`android/app/src/release/AndroidManifest.xml`](android/app/src/release/AndroidManifest.xml) (`tools:node="remove"`). Verified with `aapt dump permissions` on all three `v1.0.2` release builds:

- `android.permission.VIBRATE` — gentle haptic cues during workouts & Kegels
- `android.permission.POST_NOTIFICATIONS` — optional offline local daily reminders
- `android.permission.RECEIVE_BOOT_COMPLETED` — restores scheduled local reminders after reboot
- `android.permission.SCHEDULE_EXACT_ALARM` (`maxSdkVersion=32`) — reminder scheduling on older Android versions
- **`android.permission.INTERNET` — NOT PRESENT**

External donation, Push More, GitHub, and email links only open in your device's browser or mail app when you explicitly tap them.

---

## Download & Install

Grab the APK matching your Android device (Android 7.0 / API 24 or newer) from [**Releases → v1.0.2**](https://github.com/Foxasdf/rafiqat-al-haml/releases/latest):

| APK File | Best For | `versionCode` | Size | SHA-256 |
|---|---|---|---|---|
| `app-arm64-v8a-release.apk` | Most modern Android phones (2018+) | `2003` | 22.0 MB (`23,066,841` B) | `4DA12CB607B5CB6DE2C4538594B65A8E8CBD684DFBDF2C14F51A426D968001FC` |
| `app-armeabi-v7a-release.apk` | Older 32-bit Android phones | `1003` | 19.9 MB (`20,836,931` B) | `CB2A51D95844F49ED1DDA0929A72DBEAD37254260E08EAFFA87172207077439D` |
| `app-x86_64-release.apk` | Emulators / x86_64 tablets | `4003` | 23.1 MB (`24,253,600` B) | `A9CC1BF72ACB1E74674A609121A8FDA128D8C814A04ADB06935E2F4548352834` |

Signing certificate SHA-256 fingerprint: `F9:1D:DF:10:7F:17:B3:85:E6:D3:48:12:13:9F:29:44:5D:9E:73:3B:09:CE:BE:A6:C9:35:A9:EC:0A:FC:B9:15`

1. Download the matching `.apk` from the latest release.
2. Open it on your Android device and allow *"Install unknown apps"* for your browser/file manager if prompted.
3. Choose **English** or **العربية** on first launch and complete the quick safety check.

### Automatic Updates via Obtainium

[![Get it on Obtainium](https://img.shields.io/badge/Obtainium-One--Click%20Install-2E7257?style=for-the-badge)](https://apps.obtainium.imranr.dev/redirect?r=obtainium%3A%2F%2Fapp%2F%257B%2522id%2522%253A%2522com.rafiqat.pregnancyworkout.rafiqat_al_haml%2522%252C%2522url%2522%253A%2522https%253A%252F%252Fgithub.com%252FFoxasdf%252Frafiqat-al-haml%2522%252C%2522author%2522%253A%2522Foxasdf%2522%252C%2522name%2522%253A%2522Pregnancy%2520Companion%2522%252C%2522preferredApkIndex%2522%253A0%252C%2522additionalSettings%2522%253A%2522%257B%255C%2522includePrereleases%255C%2522%253Afalse%252C%255C%2522fallbackToOlderReleases%255C%2522%253Atrue%252C%255C%2522filterReleaseTitlesByRegEx%255C%2522%253A%255C%2522%255C%2522%252C%255C%2522filterReleaseNotesByRegEx%255C%2522%253A%255C%2522%255C%2522%252C%255C%2522verifyLatestTag%255C%2522%253Afalse%252C%255C%2522dontSortReleasesList%255C%2522%253Afalse%252C%255C%2522useLatestAssetDateAsReleaseDate%255C%2522%253Afalse%252C%255C%2522trackOnly%255C%2522%253Afalse%252C%255C%2522versionExtractionRegEx%255C%2522%253A%255C%2522%255C%2522%252C%255C%2522matchGroupToUse%255C%2522%253A%255C%2522%255C%2522%252C%255C%2522versionDetection%255C%2522%253Atrue%252C%255C%2522releaseDateAsVersion%255C%2522%253Afalse%252C%255C%2522useVersionCodeAsOSVersion%255C%2522%253Afalse%252C%255C%2522apkFilterRegEx%255C%2522%253A%255C%2522app-.%252A-release%255C%255C%255C%255C.apk%2524%255C%2522%252C%255C%2522invertAPKFilter%255C%2522%253Afalse%252C%255C%2522autoApkFilterByArch%255C%2522%253Atrue%252C%255C%2522appName%255C%2522%253A%255C%2522%255C%2522%252C%255C%2522exemptFromBackgroundUpdates%255C%2522%253Afalse%252C%255C%2522skipUpdateNotifications%255C%2522%253Afalse%252C%255C%2522about%255C%2522%253A%255C%2522Calm%252C%2520safe%252C%2520100%2525%2520offline%2520pregnancy%2520workouts%2520in%2520English%2520%2528LTR%2529%2520and%2520Arabic%2520%2528RTL%2529.%255C%2522%257D%2522%257D)

You can also import [`docs/obtainium.json`](docs/obtainium.json) directly inside Obtainium — it enables automatic ABI matching (`app-*-release.apk`).

> **F-Droid & IzzyOnDroid Status:** Fastlane metadata ([`fastlane/metadata/android/`](fastlane/metadata/android/)), `dependenciesInfo` stripping, unsigned reproducible build support, permanent release signing (`v1.0.2`), and submission drafts ([`docs/publishing/`](docs/publishing/)) are complete and ready for submission to IzzyOnDroid and F-Droid.
>
> *Note for existing `v1.0.0` / `v1.0.1` installs:* Those early preview APKs were signed with the Android debug keystore. Updating to `v1.0.2` (signed with the permanent release key) requires a one-time uninstall and reinstall.

---

## Support the Developer

Pregnancy Companion is free forever with zero ads, zero accounts, and zero paywalls. If it helped you or someone you love, voluntary support helps maintain this app, **Push More**, and future privacy-first indie tools:

[![Liberapay](https://img.shields.io/badge/Liberapay-VioletFox-F6C915?style=for-the-badge&logo=liberapay&logoColor=182921)](https://en.liberapay.com/VioletFox/)
[![Patreon](https://img.shields.io/badge/Patreon-pushmore-FF424D?style=for-the-badge&logo=patreon&logoColor=white)](https://www.patreon.com/c/pushmore)
[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-pushmore-FFDD00?style=for-the-badge&logo=buymeacoffee&logoColor=182921)](https://buymeacoffee.com/pushmore)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-pushmore-13C3FF?style=for-the-badge&logo=kofi&logoColor=white)](https://ko-fi.com/pushmore)

- **Liberapay:** https://en.liberapay.com/VioletFox/
- **Patreon:** https://www.patreon.com/c/pushmore
- **Buy Me a Coffee:** https://buymeacoffee.com/pushmore
- **Ko-fi:** https://ko-fi.com/pushmore

---

## About the Developer

Built by **Mohammed Aljald** (**Violet Fox Studio**) — indie developer focused on fast, offline-first health and fitness apps with zero ads or tracking.

- **Also by Violet Fox Studio — [Push More](https://pushmore-app.netlify.app):** Offline Android strength-training companion with an interactive 3D anatomy map across 33 muscles, 987 bundled exercises (1,974 WebP images), progressive overload suggestions, plate calculator, mesocycles, 68 achievements, and CSV/PDF exports.
- **GitHub:** https://github.com/Foxasdf
- **Email:** `violetfoxasdf@gmail.com`

---

## Build from Source

**Prerequisites:** Flutter SDK (Dart `^3.8.1`), Android SDK (`compileSdk 35`, `minSdk 24`).

```bash
git clone https://github.com/Foxasdf/rafiqat-al-haml.git
cd rafiqat-al-haml

flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs

flutter analyze
flutter test

# Clean split-per-ABI release build (recommended on Windows across drives)
flutter clean
flutter pub get
flutter gen-l10n
flutter build apk --release --split-per-abi
```

Output APKs appear in `build/app/outputs/flutter-apk/`.

> **Release Signing:** `android/app/build.gradle.kts` reads `android/key.properties` (or `KEYSTORE_PATH`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, and `KEY_PASSWORD` environment variables) and **never falls back to the debug keystore**. Without signing credentials, Gradle emits unsigned release APKs ready for F-Droid and IzzyOnDroid reproducible-build verification. Google Play's encrypted `DEPENDENCY_INFO_BLOCK` is disabled via `dependenciesInfo { includeInApk = false; includeInBundle = false }`. See [`docs/publishing/RELEASE_CHECKLIST.md`](docs/publishing/RELEASE_CHECKLIST.md) for signing and submission steps.

---

## Project Layout

```text
.github/
  FUNDING.yml              # GitHub Sponsor button configuration
  ISSUE_TEMPLATE/          # Bug report & feature request forms
assets/
  data/                    # exercises_{ar,en}.json, safety_content_{ar,en}.json, plan_templates.json
  animations/              # Original 2D poses & Lottie assets
  audio/                   # Offline WAV cues
  fonts/                   # Bundled Cairo font (SIL OFL)
docs/
  branding/                # Custom botanical app icon (512px store & 256px rounded README)
  obtainium.json           # Importable Obtainium app configuration
  publishing/              # F-Droid recipe draft, IzzyOnDroid RFP draft & release checklist
  screenshots/play-phone/
fastlane/
  metadata/android/        # Store listings, changelogs, icon & screenshots (en-US, ar)
lib/
  core/                    # Theme tokens, router, external links, reminders, audio, widgets
  data/                    # Drift SQLite schema v2, repositories, bundled asset loader
  domain/                  # Week calculator, safety rule engine, plan generator, donation policy
  features/                # Language picker, onboarding, home, player, Kegel, library, progress, safety, support, about
  l10n/                    # app_ar.arb & app_en.arb localization bundles
test/                      # Unit, parity, safety & widget tests
```

---

## رفيقة الحمل (ملخص بالعربية)

<div dir="rtl">

تطبيق **رفيقة الحمل** هو تطبيق أندرويد مجاني بالكامل و**دون إنترنت 100%** لمساعدة الحامل على ممارسة تمارين منزلية هادئة وآمنة أسبوعاً بأسبوع:

- **اختيار اللغة عند أول تشغيل:** واجهة عربية كاملة من اليمين إلى اليسار (RTL) أو إنجليزية (LTR) مع إمكانية التبديل في أي وقت من صفحة **ملفي**.
- **75 تمريناً آمناً مترجماً بالكامل** مع فلترة تلقائية تستبعد التمارين غير المناسبة لمرحلة الحمل (مثل القفز وحبس النفس، الاستلقاء على الظهر بعد الأسبوع 16، والتمارين غير المتناظرة عند وجود ألم في الوركين أو قاع الحوض).
- **مدرب يومي لقاع الحوض (كيغل)**، مشغّل تمارين برسوم ثنائية الأبعاد وتنبيهات صوتية محلية، وزر سريع **علامات التوقف** في جميع الشاشات.
- **خصوصية كاملة:** تم إزالة صلاحية الإنترنت `INTERNET` نهائياً من نسخ الإصدار (`release`). لا إعلانات ولا حسابات ولا تتبع.
- **دعم المطور (اختياري تماماً):** جميع الميزات مفتوحة للجميع. يمكنكِ دعم استمرار التطبيق وتطبيق **Push More** عبر Liberapay أو Patreon أو Buy Me a Coffee أو Ko-fi من الروابط أعلاه.

> **تنبيه طبي:** يعتمد التطبيق على إرشادات عامة مستوحاة من توصيات ACOG وCSEP/SOGC وGAQ-P وRCOG، ولا يغني عن استشارة طبيبتكِ أو القابلة المتابعة لحملكِ.

</div>

---

## License

Copyright © 2026 **Mohammed Aljald / Violet Fox Studio**.

This project is licensed under the **GNU General Public License v3.0 (GPLv3)** — see the [`LICENSE`](LICENSE) file for the full text.

The bundled **Cairo** font is licensed separately under the SIL Open Font License ([`assets/licenses/OFL.txt`](assets/licenses/OFL.txt)).
