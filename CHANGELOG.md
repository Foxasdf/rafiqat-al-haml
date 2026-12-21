# Changelog

All notable changes to **Pregnancy Companion / رفيقة الحمل** are documented here.

## [1.0.2] - 2026-12-21

### Added
- **Permanent Release Signing:** Release APKs are now signed with the permanent release keystore (replacing the earlier preview debug signature). Updating from `v1.0.0`/`v1.0.1` requires a one-time uninstall and reinstall.
- **Store & Reproducible-Build Readiness:** Added bilingual Fastlane metadata (`fastlane/metadata/android/en-US/` and `ar/`), Obtainium configuration (`docs/obtainium.json`) with one-click badge, and F-Droid / IzzyOnDroid submission templates (`docs/publishing/`).
- **Unsigned Reproducible Build Fallback:** `android/app/build.gradle.kts` reads `android/key.properties` or `KEYSTORE_*` environment variables and emits unsigned release APKs when absent (never falling back to the debug key).

### Fixed
- **Unique Split-ABI `versionCode`s:** Fixed Flutter 3.32.8's `--split-per-abi` `versionCodeOverride` bug so each architecture gets a distinct `versionCode` (`armeabi-v7a`: `1003`, `arm64-v8a`: `2003`, `x86_64`: `4003`).
- **Removed `DEPENDENCY_INFO_BLOCK`:** Disabled Google Play's encrypted dependency metadata block (`dependenciesInfo { includeInApk = false; includeInBundle = false }`) for F-Droid and IzzyOnDroid compliance.

## [1.0.1] - 2026-12-21

### Added
- **Custom Botanical App Icon:** Replaced the default Flutter template logo with an original maternal-wellness lotus sprout emblem matching the app's exact botanical palette (`#2E7257`, `#F9F6EE`, `#DCECE3`, terracotta clay accent).
- **Android Adaptive & Round Icons:** Added full `mipmap-anydpi-v26/` adaptive icon resources (`ic_launcher.xml`, `ic_launcher_round.xml`, `@color/ic_launcher_background`, foreground layers across `mdpi`–`xxxhdpi`), legacy rounded-square and round PNG icons, and `android:roundIcon` support.
- **Android 13+ Material You Monochrome Icon:** Added `ic_launcher_monochrome.png` across all densities so launchers with themed icons display a crisp monochrome lotus.
- **Branding Assets:** Added `docs/branding/app-icon.png` (`512×512`) and `docs/branding/app-icon-rounded.png` (`256×256`) for the README hero and store listings.

## [1.0.0] - 2026-12-21

### Added
- **Full Bilingual Support (Arabic RTL & English LTR):** Complete UI translations, localized `exercises_ar.json` & `exercises_en.json` (75 pregnancy-safe exercises each with 100% metadata/safety parity), localized `safety_content_ar.json` & `safety_content_en.json`, and bilingual plan templates.
- **First-Startup Language Picker (`/language`):** Clean bilingual chooser presented before onboarding so users can select العربية or English immediately (and switch anytime from Profile & Settings).
- **Support & Donations (`/support`):** Optional, zero-pressure patronage page linking to Liberapay, Patreon, Buy Me a Coffee, and Ko-fi (with copy-link fallback).
- **Gentle Donation Reminder:** Non-intrusive, dismissible reminder sheet shown only after completing 3+ workouts, with a 30-day cooldown and a permanent *Don't Remind Me Again* toggle.
- **About the Developer (`/about`):** Indie creator profile for Violet Fox Studio (developer of Push More), app privacy pledge, links to Push More / GitHub / email, version info, and offline open-source licenses.
- **Automatic Gestational Week Tracking & Safety Filter:** Offline Naegele 280-day calculator with hard ACOG 804 / CSEP/SOGC 2019 / GAQ-P / RCOG exclusion rules.
- **Guided Workout Player & Daily Kegel Trainer:** Original parametric 2D maternal pose animations, offline WAV audio cues, haptics, mid-workout intensity reduction, 1-tap Warning Signs sheet, and local Drift SQLite persistence.
- **100% Offline Privacy Guarantee:** Release APKs explicitly strip `android.permission.INTERNET` via release manifest; external support links open only in the device browser when tapped.
- **GitHub Sponsorship Configuration:** Added `.github/FUNDING.yml` and bilingual documentation.
- **License:** Licensed under the GNU General Public License v3.0 (`GPLv3`).
