# Google Sign-In Setup Guide

## Error Code 10 Fix

If you're getting **"ApiException: 10"** when trying to sign in with Google, it means the Google Sign-In is not properly configured. Follow these steps:

## Step 1: Get Your App's SHA-1 Fingerprint

### For Debug Build:
```bash
cd android
./gradlew signingReport
```

Or on Windows:
```bash
cd android
gradlew.bat signingReport
```

Look for the SHA-1 hash in the output. It will look something like:
```
SHA-1: AB:CD:EF:12:34:56:78:90:...
```

### For Release Build:
If you have a release keystore, use:
```bash
keytool -list -v -keystore path/to/your/keystore.jks -alias your_alias
```

## Step 2: Register in Google Cloud Console

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Go to **APIs & Services** → **Credentials**
4. Create OAuth 2.0 credentials for Android:
   - Application type: Android
   - Package name: `com.example.meditation_and_mindfulness`
   - SHA-1 fingerprint: (paste the one from Step 1)
5. Save and download the **google-services.json** file

## Step 3: Update google-services.json

1. Replace the file at: `android/app/google-services.json`
2. Rebuild the app:
```bash
flutter clean
flutter pub get
flutter run
```

## Step 4: Verify Configuration

Check that `android/app/build.gradle` has:
```gradle
plugins {
    id 'com.google.gms.google-services'
}
```

And that `android/build.gradle` has the Google Services plugin:
```gradle
plugins {
    id 'com.google.gms.google-services' version '4.4.0' apply false
}
```

## Step 5: Enable Required APIs

In Google Cloud Console, enable:
- Google Sign-In API
- Google Identity and Access Management (IAM) API

## Troubleshooting

### Common Issues:

1. **SHA-1 Mismatch**: Make sure the SHA-1 in Google Console exactly matches your app's SHA-1
2. **Wrong Package Name**: Verify `android/app/build.gradle` has the correct `applicationId`
3. **Missing google-services.json**: Ensure the file is in `android/app/` directory
4. **Gradle Cache**: Run `flutter clean` before rebuilding

### Debug Mode:

The debug app uses the debug keystore SHA-1. If you want to test with a production keystore, update the SHA-1 in Google Console accordingly.

## Testing

After completing setup:
1. Run `flutter clean`
2. Run `flutter run`
3. Tap "Continue with Google"
4. Check the console logs - you should see:
   - `🔵 Starting Google Sign-In...`
   - `✅ Google account selected: ...`
   - `✅ Google login successful: ...`

If you still see error 10, double-check your SHA-1 fingerprint and Google Console configuration.
