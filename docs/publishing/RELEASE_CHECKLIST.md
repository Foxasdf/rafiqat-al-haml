# Publishing Checklist: Obtainium, IzzyOnDroid & F-Droid

This guide walks through cutting a properly signed `v1.0.2` release and submitting **Pregnancy Companion / رفيقة الحمل** (`com.rafiqat.pregnancyworkout.rafiqat_al_haml`) to all three platforms.

---

## Step 1 — Create & Back Up Your Permanent Release Keystore (Once Only!)

> **Critical:** Do **not** commit `*.jks`, `*.keystore`, or `android/key.properties` to Git (all are already gitignored). Back up your keystore file and password in a password manager / offline backup — losing them means you can never ship in-place updates on IzzyOnDroid or Obtainium.

On Windows (using JDK `keytool`):

```powershell
# Store outside the Git repository, e.g. D:\Secrets\
New-Item -ItemType Directory -Force "D:\Secrets" | Out-Null
& "C:\Program Files\Java\jdk-23\bin\keytool.exe" -genkeypair -v `
  -keystore "D:\Secrets\rafiqat-upload.jks" `
  -keyalg RSA -keysize 4096 -validity 10000 `
  -alias rafiqat
```

Then create `android/key.properties` locally (never commit it):

```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=rafiqat
storeFile=D:/Secrets/rafiqat-upload.jks
```

*(Alternatively, export `KEYSTORE_PATH`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, and `KEY_PASSWORD` in CI/shell.)*

---

## Step 2 — Bump Version to `1.0.2+3`, Clean Build & Verify

1. Update `version: 1.0.2+3` in `pubspec.yaml`, add `1.0.2` entry in `CHANGELOG.md`, and add `fastlane/metadata/android/{en-US,ar}/changelogs/` files for the release (`1003.txt`, `2003.txt`, `4003.txt` — or matching base changelog).
2. Run a **clean** split-ABI build (always run `flutter clean` before release builds):
   ```powershell
   flutter clean
   flutter pub get --enforce-lockfile
   flutter gen-l10n
   flutter analyze
   flutter test
   flutter build apk --release --split-per-abi
   ```
3. Verify the 3 generated APKs (`app-arm64-v8a-release.apk`, `app-armeabi-v7a-release.apk`, `app-x86_64-release.apk`):
   - `apksigner verify --print-certs <apk>` shows **your** certificate (NOT `CN=Android Debug`).
   - `aapt dump badging <apk>` shows distinct `versionCode`s: `1003` (`armeabi-v7a`), `2003` (`arm64-v8a`), `4003` (`x86_64`).
   - `aapt dump permissions <apk>` confirms `android.permission.INTERNET` is **NOT present**.
   - Signing block does **NOT** contain `0x504b4453` (`DEPENDENCY_INFO_BLOCK`).
   - Each APK is under **30 MB** (IzzyOnDroid requirement).
4. Commit, tag `v1.0.2`, push to `origin main --tags`, and publish GitHub Release `v1.0.2` with the 3 signed APKs + SHA-256 checksums.

---

## Step 3 — Publish on Obtainium (Instant)

Obtainium pulls straight from GitHub Releases — **no review queue required**.
- Config file: [`docs/obtainium.json`](../obtainium.json)
- 1-click install badge & link: already added to the top-level [`README.md`](../../README.md).
- Recommend users install starting from the signed `v1.0.2` release so future updates install cleanly in place without uninstalling.

---

## Step 4 — Submit to IzzyOnDroid (Codeberg)

1. Open https://codeberg.org/IzzyOnDroid/repodata/issues/new/choose (do **not** use the archived GitLab repo).
2. Copy the prepared issue title and body from [`docs/publishing/izzyondroid-rfp.md`](izzyondroid-rfp.md).
3. Wait for maintainer review (usually a few days). Because `dependenciesInfo` is disabled, Fastlane metadata is included, `INTERNET` is stripped, and APKs are under 30 MB, review is typically smooth.

---

## Step 5 — Submit to F-Droid (Main Repo on GitLab)

1. Fork https://gitlab.com/fdroid/fdroiddata on GitLab and clone your fork.
2. Copy [`docs/publishing/fdroid/com.rafiqat.pregnancyworkout.rafiqat_al_haml.yml`](fdroid/com.rafiqat.pregnancyworkout.rafiqat_al_haml.yml) into `metadata/com.rafiqat.pregnancyworkout.rafiqat_al_haml.yml` in your `fdroiddata` fork.
3. Remove the top comment block and confirm `versionName`, `versionCode`s, and `commit: v1.0.2` match your signed tag.
4. Run `fdroid lint com.rafiqat.pregnancyworkout.rafiqat_al_haml` (or let GitLab CI check it on your MR).
5. Open a Merge Request against `fdroid/fdroiddata` (`master`).
   - **Heads-up:** `sqlite3_flutter_libs 0.5.42` fetches `eu.simonbinder:sqlite3-native-library:3.52.0` from Maven Central. If F-Droid reviewers request building SQLite from source, plan a follow-up upgrade to `package:sqlite3` v3.x native build hooks.
