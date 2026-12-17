import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

// Firma de release. Local: `android/key.properties` (fuera de git). Codemagic:
// el keystore subido como secreto expone CM_KEYSTORE_PATH, CM_KEYSTORE_PASSWORD,
// CM_KEY_ALIAS y CM_KEY_PASSWORD. Ver openspec/changes/add-android-release.
val ciKeystorePath: String? = System.getenv("CM_KEYSTORE_PATH")
val hasKeyProperties = keystorePropertiesFile.exists()
val hasCiKeystore = !ciKeystorePath.isNullOrEmpty()
val hasReleaseKey = hasKeyProperties || hasCiKeystore
val isCi = System.getenv("CI") == "true" || System.getenv("CM_BUILD_ID") != null

android {
    namespace = "com.artlab.reevo"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.artlab.reevo"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        // Se mantiene en Android 8.0+ (API 26), el mínimo que exigía el SDK de
        // suscripciones anterior; purchases_flutter acepta API 21+, así que
        // bajarlo es posible pero fuera del alcance de migrate-to-revenuecat.
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            if (hasCiKeystore) {
                keyAlias = System.getenv("CM_KEY_ALIAS")
                keyPassword = System.getenv("CM_KEY_PASSWORD")
                storeFile = file(ciKeystorePath!!)
                storePassword = System.getenv("CM_KEYSTORE_PASSWORD")
            } else if (hasKeyProperties) {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = file(keystoreProperties["storeFile"] as String)
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    buildTypes {
        release {
            // Firma con la upload key (keystore de Codemagic o
            // android/key.properties, fuera de git). Sin clave, en local cae al
            // signing de debug para que `flutter run --release` no rompa; en
            // CI el build falla (ver el chequeo al final del archivo) para no
            // producir un bundle que Play rechazaría.
            signingConfig = if (hasReleaseKey) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }
}

flutter {
    source = "../.."
}

// En CI un release sin la upload key no debe caer a la firma de debug: se corta
// antes de compilar con un mensaje claro.
gradle.taskGraph.whenReady {
    val buildsRelease = allTasks.any {
        it.name.matches(Regex("(assemble|bundle|package)Release"))
    }
    if (isCi && buildsRelease && !hasReleaseKey) {
        throw GradleException(
            "Falta la upload key: define CM_KEYSTORE_PATH, CM_KEYSTORE_PASSWORD, " +
                "CM_KEY_ALIAS y CM_KEY_PASSWORD (keystore de Codemagic) o android/key.properties."
        )
    }
}
