import java.util.Properties
import java.io.FileInputStream


plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// ---- Load keystore cho release từ key.properties hoặc ENV ----
val keyProps =  Properties()
val keyPropsFile = rootProject.file("key.properties") // đặt file ở: android/key.properties


if (keyPropsFile.exists()) {
   println("Apply key.properties")
   keyProps.load(FileInputStream(keyPropsFile))
} else {
   println("key.properties not found. Use ENV or defaults.")
   val env = System.getenv()
   keyProps["keyAlias"]      = env["ANDROID_KEY_ALIAS"]      ?: "upload"
   keyProps["keyPassword"]   = env["ANDROID_KEY_PASSWORD"]   ?: "password"
   keyProps["storePassword"] = env["ANDROID_STORE_PASSWORD"] ?: "password"
   keyProps["storeFile"]     = env["ANDROID_STORE_FILE"]     ?: "keystore/release.keystore"
}


android {
    namespace = "com.thienanstudio.web_browser"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    compileOptions {
        // Use Java 17 to avoid source/target 8 warnings on newer JDKs
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.thienanstudio.web_browser"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
       create("release") {
           keyAlias = keyProps.getProperty("keyAlias")
           keyPassword = keyProps.getProperty("keyPassword")
           storePassword = keyProps.getProperty("storePassword")
           storeFile = file(keyProps.getProperty("storeFile"))
       }
   }


    buildTypes {
  	getByName("debug") {
           isDebuggable = true
           // KHÔNG gán signingConfig -> dùng ~/.android/debug.keystore mặc định
       }
       getByName("release") {
           isDebuggable = false
           isMinifyEnabled = true
           // shrinkResources = true // mở nếu muốn
           proguardFiles(
               getDefaultProguardFile("proguard-android-optimize.txt"),
               "proguard-rules.pro"
           )
           signingConfig = signingConfigs.getByName("release")
       }
   }

}

flutter {
    source = "../.."
}
