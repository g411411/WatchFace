# Orbit Classic for Galaxy Watch8 Classic

[Watch Face Format 4](https://developer.android.com/training/wearables/wff) for Wear OS 6 and later (API 36+). The resource-only app uses the ID dev.orbitclassic.watch so it can coexist with Orbit Five.

![Default dial at 10:10](app/src/main/res/drawable-nodpi/preview.png)

The black dial has large white Arabic numerals and two white hands. The shorter, thicker hand shows hours. There are no widgets, maps or data providers. The catalog preview is drawn locally and the system font may vary on the watch.

## Show seconds

Long-press the face, choose Customize and enable **Seconds hand**. This [WFF switch](https://developer.android.com/reference/wear-os/wff/user-configuration/boolean-configuration) adds an orange-red sweeping hand at 5 Hz. It defaults to off and stays hidden in ambient mode.

## Build offline

Use JDK 17, Gradle 8.11.1, Android SDK Platform 36, Build Tools 35.0.0 and a populated Gradle cache with Android Gradle Plugin 8.10.1 and its dependencies. Set the SDK location via an existing ANDROID_HOME or local.properties. No wrapper is bundled. From the project root run

    gradle --offline -Pandroid.builder.sdkDownload=false :app:assembleRelease

The unsigned output is app/build/outputs/apk/release/app-release-unsigned.apk. Installation requires a signed APK. Use an existing signing setup. Avoid running assembleDebug without an existing debug keystore because Android tooling can generate a key.

## Install

With Platform Tools and a previously authorized watch, replace WATCH_SERIAL and the signed APK path below.

    adb devices
    adb -s WATCH_SERIAL install -r path/to/signed.apk

Long-press the current face, open Add watch face and select Orbit Classic.

## Source and checks

Edit [watchface.xml](app/src/main/res/raw/watchface.xml). On Windows, ./tools/art.ps1 regenerates the hand PNGs and static preview. The PNGs are included. Run ./tools/check.ps1 to check XML parsing, both seconds settings, hand dimensions and pivots, numerals, localized labels and preview size.

Local checks passed. The Android toolchain was unavailable. APK compilation, official WFF validation and watch testing remain unverified. On device, check both seconds settings and ambient mode.
"# WatchFace" 
