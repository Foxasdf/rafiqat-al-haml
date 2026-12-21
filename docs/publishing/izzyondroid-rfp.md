# IzzyOnDroid Inclusion Request (RFP) Draft

> **Where to submit:** Open a new **App Inclusion Request** issue on Codeberg at  
> https://codeberg.org/IzzyOnDroid/repodata/issues/new/choose  
> *(Note: IzzyOnDroid moved from GitLab `IzzyOnDroid/repo` to Codeberg `IzzyOnDroid/repodata` — do not submit on the archived GitLab repo.)*
>
> **Prerequisite before submitting:** Cut release **`v1.0.2`** signed with your permanent **release keystore** (NOT the Android debug keystore — IzzyOnDroid rejects debug-signed APKs).

---

## Suggested Issue Title

```text
Pregnancy Companion (com.rafiqat.pregnancyworkout.rafiqat_al_haml)
```

## Ready-to-Paste Issue Body

```markdown
- **App name:** Pregnancy Companion (رفيقة الحمل)
- **Package ID:** `com.rafiqat.pregnancyworkout.rafiqat_al_haml`
- **License:** GPL-3.0-only (`LICENSE` in repository root)
- **Source code:** https://github.com/Foxasdf/rafiqat-al-haml
- **Releases (signed split-ABI APKs):** https://github.com/Foxasdf/rafiqat-al-haml/releases
- **Issue tracker:** https://github.com/Foxasdf/rafiqat-al-haml/issues
- **Changelog:** https://github.com/Foxasdf/rafiqat-al-haml/blob/main/CHANGELOG.md
- **Category:** Sports & Health
- **Fastlane metadata:** Present in `fastlane/metadata/android/en-US/` and `fastlane/metadata/android/ar/` (title, short/full description, changelog, 512×512 RGB icon, 1080×1920 RGB phone screenshots)
- **Funding:** `.github/FUNDING.yml` present (Liberapay, Patreon, Buy Me a Coffee, Ko-fi)

### Summary
Calm, free, ad-free, 100% offline Flutter pregnancy workout app in English (LTR) and Arabic (RTL). Includes automatic gestational week tracking, 75 localized pregnancy-safe exercises, clinical safety filtering (ACOG 804 / CSEP/SOGC 2019 / GAQ-P / RCOG inspired), a guided 2D workout player, and a daily pelvic floor (Kegel) trainer.

### Privacy & Compliance Notes
- **`android.permission.INTERNET` removed** in `android/app/src/release/AndroidManifest.xml` (`tools:node="remove"`).
- **Only permissions requested:** `VIBRATE`, `POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED`, `SCHEDULE_EXACT_ALARM` (`maxSdkVersion=32`).
- **Zero trackers, ads, analytics, Firebase, or Google Play Services.**
- **`DEPENDENCY_INFO_BLOCK` disabled** (`dependenciesInfo { includeInApk = false; includeInBundle = false }`).
- **APK sizes:** Per-ABI split APKs (~20–24 MB each, under the 30 MB limit) with unique Flutter ABI `versionCode`s (`1000+`, `2000+`, `4000+`).
- **Reproducible builds friendly:** `pubspec.lock` committed; Gradle leaves release APKs unsigned when `key.properties` / `KEYSTORE_*` env vars are absent. Flutter `3.32.8` (Dart `3.8.1`), OpenJDK `11` bytecode target, NDK `27.0.12077973`.
```
