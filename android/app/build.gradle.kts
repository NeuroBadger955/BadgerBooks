plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.neurobadger.badgerbooks"
    compileSdk = 36
    ndkVersion = "28.2.13676358"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.neurobadger.badgerbooks"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 26
        targetSdk = 36
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    val internalBuild = System.getenv("BADGERBOOKS_INTERNAL") == "true"
    val keyPath = System.getenv("BADGERBOOKS_STORE_FILE")
    signingConfigs {
        if (!internalBuild && !keyPath.isNullOrBlank()) {
            create("production") {
                storeFile = file(keyPath)
                storePassword = requireNotNull(System.getenv("BADGERBOOKS_STORE_PASSWORD"))
                keyAlias = requireNotNull(System.getenv("BADGERBOOKS_KEY_ALIAS"))
                keyPassword = requireNotNull(System.getenv("BADGERBOOKS_KEY_PASSWORD"))
            }
        }
    }

    buildTypes {
        release {
            if (internalBuild) {
                applicationIdSuffix = ".internal"
                versionNameSuffix = "-internal"
                signingConfig = signingConfigs.getByName("debug")
            } else if (!keyPath.isNullOrBlank()) {
                signingConfig = signingConfigs.getByName("production")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
