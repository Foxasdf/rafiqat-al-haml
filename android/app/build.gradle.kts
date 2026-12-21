import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}

val releaseStoreFilePath: String? =
    keystoreProperties.getProperty("storeFile")?.takeIf { it.isNotBlank() }
        ?: System.getenv("KEYSTORE_PATH")?.takeIf { it.isNotBlank() }
val releaseStorePassword: String? =
    keystoreProperties.getProperty("storePassword")?.takeIf { it.isNotBlank() }
        ?: System.getenv("KEYSTORE_PASSWORD")?.takeIf { it.isNotBlank() }
val releaseKeyAlias: String? =
    keystoreProperties.getProperty("keyAlias")?.takeIf { it.isNotBlank() }
        ?: System.getenv("KEY_ALIAS")?.takeIf { it.isNotBlank() }
val releaseKeyPassword: String? =
    keystoreProperties.getProperty("keyPassword")?.takeIf { it.isNotBlank() }
        ?: System.getenv("KEY_PASSWORD")?.takeIf { it.isNotBlank() }

val resolvedReleaseStoreFile = releaseStoreFilePath?.let { path ->
    val direct = file(path)
    if (direct.exists()) direct else rootProject.file(path)
}
val hasReleaseSigning =
    resolvedReleaseStoreFile != null &&
        resolvedReleaseStoreFile.exists() &&
        releaseStorePassword != null &&
        releaseKeyAlias != null &&
        releaseKeyPassword != null

val abiVersionCodes = mapOf(
    "armeabi-v7a" to 1,
    "arm64-v8a" to 2,
    "x86" to 3,
    "x86_64" to 4,
)

android {
    namespace = "com.rafiqat.pregnancyworkout.rafiqat_al_haml"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    // Omit Google Play's encrypted DEPENDENCY_INFO_BLOCK so APKs stay transparent
    // and verifiable for F-Droid and IzzyOnDroid reproducible builds.
    dependenciesInfo {
        includeInApk = false
        includeInBundle = false
    }

    defaultConfig {
        applicationId = "com.rafiqat.pregnancyworkout.rafiqat_al_haml"
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        multiDexEnabled = true
    }

    signingConfigs {
        if (hasReleaseSigning) {
            create("release") {
                storeFile = resolvedReleaseStoreFile
                storePassword = releaseStorePassword
                keyAlias = releaseKeyAlias
                keyPassword = releaseKeyPassword
            }
        }
    }

    buildTypes {
        release {
            // Never fall back to the debug keystore for release builds.
            // Without key.properties (or KEYSTORE_* env vars), Gradle emits unsigned
            // release APKs so F-Droid and IzzyOnDroid verification builders succeed.
            if (hasReleaseSigning) {
                signingConfig = signingConfigs.getByName("release")
            }
        }
    }

    // Work around Flutter 3.32.x leaving output.versionCodeOverride unassigned
    // during --split-per-abi builds; keeps ABI version codes unique and matches
    // Flutter's standard abiMultiplier * 1000 + versionCode convention.
    val splitPerAbiEnabled =
        project.findProperty("split-per-abi")?.toString()?.toBoolean() ?: false
    if (splitPerAbiEnabled) {
        applicationVariants.configureEach {
            outputs.forEach { output ->
                @Suppress("DEPRECATION")
                val apkOutput = output as com.android.build.gradle.api.ApkVariantOutput
                @Suppress("DEPRECATION")
                val abiFilter =
                    apkOutput.getFilter(com.android.build.VariantOutput.FilterType.ABI)
                val abiMultiplier = abiVersionCodes[abiFilter]
                if (abiMultiplier != null) {
                    apkOutput.versionCodeOverride = abiMultiplier * 1000 + flutter.versionCode
                }
            }
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
