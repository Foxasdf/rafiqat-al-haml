# Changelog

All notable changes to **Pregnancy Companion / رفيقة الحمل** are documented here.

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
