# Slow and Steady for Android

A small native Android app that shows the game full screen in a WebView. The game files are bundled inside the app, so it works offline and asks for no permissions at all.

```
android/
  sync-web.sh                 copies ../index.html into the app (run after every game change)
  app/src/main/assets/www/    the game as the app ships it
  app/src/main/java/.../MainActivity.java
  app/src/main/res/           app name, colours, theme, adaptive icon (vector)
  store/                      Play listing images and privacy policy
```

## Before your first build

1. **Free disk space.** Android Studio plus the SDK needs about 8 to 10 GB. This Mac had 1.6 GB free when the project was made.
2. **Install Android Studio** from developer.android.com/studio. It includes Java and the Android SDK.
3. **Pick your app id.** In `app/build.gradle`, change `applicationId 'com.slowandsteady.game'` to something unique to you, such as `com.yourname.slowandsteady`. It can never change after the first upload to Play.
4. **Optional: bundle the Fredoka font.** Download Fredoka from Google Fonts (free, Open Font License), save the .ttf as `app/src/main/assets/www/fonts/Fredoka.ttf`, then run `./sync-web.sh`. Without it, the app uses the phone's own font.

## Build and try it

1. Run `./sync-web.sh` from this folder to copy the latest game in.
2. In Android Studio choose **Open** and pick this `android` folder. Let it sync; accept any offer to upgrade the Android Gradle plugin.
3. Plug in an Android phone with USB debugging on, or create an emulator in Device Manager, and press **Run**.

Things to check on a real phone: taps and drag-to-aim, the status bar not covering the header, progress kept after closing the app, and the back button closing the app.

## Make the release build

1. Create an upload key (once; keep the file and passwords safe and backed up):
   ```
   keytool -genkeypair -v -keystore upload-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
   `keytool` comes with Android Studio's Java, at `/Applications/Android Studio.app/Contents/jbr/Contents/Home/bin/keytool`.
2. Next to `settings.gradle`, create `keystore.properties` (it is git-ignored):
   ```
   storeFile=upload-key.jks
   storePassword=your-store-password
   keyAlias=upload
   keyPassword=your-key-password
   ```
3. In Android Studio: **Build > Generate Signed App Bundle or APK > Android App Bundle**, or run `./gradlew bundleRelease` (Android Studio creates the Gradle wrapper on first sync). The bundle lands in `app/build/outputs/bundle/release/app-release.aab`.
4. For each update, raise `versionCode` (and usually `versionName`) in `app/build.gradle`.

## Publish on Google Play

1. Create a developer account at play.google.com/console (one-time $25 fee, identity check).
2. **Create app**: name "Slow and Steady", type Game, free.
3. **Store listing**:
   - App icon: `store/icon-512.png` (512×512)
   - Feature graphic: `store/feature-graphic.png` (1024×500)
   - At least 2 phone screenshots: take them from the emulator or your phone (Level 1, a Kantorovich level with arrows, a win screen with the plan table)
   - Short description idea: "A patient tortoise puzzle: plan the cheapest route, one slow stride at a time."
4. **Privacy policy**: Play needs a public web page. Put the text from `store/PRIVACY.md` on any public page you control and paste its link.
5. **App content**:
   - Data safety: no data collected, no data shared.
   - Ads: no ads.
   - Content rating questionnaire: a puzzle game with no violence or user interaction, which usually rates Everyone or PEGI 3.
   - Target audience: choose 13+ unless you mean to follow the Families policy for children.
6. **Testing**: new personal developer accounts must run a closed test with at least 12 testers opted in for 14 days in a row before applying for production (check the current rule in Play Console). Upload the .aab to a closed testing track, add testers by email, and share the opt-in link.
7. After the closed test, apply for production access, then roll out the release.

Let Play App Signing manage the app signing key (the default). Your `upload-key.jks` only signs uploads; if you ever lose it, Google can reset it.

## Updating the game later

Edit `../index.html`, run `./sync-web.sh`, raise `versionCode`, build a new bundle, and upload it.
