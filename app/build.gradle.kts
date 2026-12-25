plugins {
    id("com.android.application") version "8.10.1"
}

android {
    namespace = "dev.orbitclassic.watch"
    compileSdk = 36
    defaultConfig {
        applicationId = "dev.orbitclassic.watch"
        minSdk = 36
        targetSdk = 36
        versionCode = 1
        versionName = "1.0"
    }
}
