# Child Meal Planner

A Material 3 Android application for planning child-friendly meals.

## Features

- Daily progress and meal checklist
- Seven-day weekly planner
- Quick meal ideas
- Persistent local meal data
- Light and dark themes

## Development

```powershell
flutter pub get
flutter analyze
flutter build apk --debug
```

## Download the APK

The GitHub Actions workflow builds an APK after every push to `main` and can
also be run manually:

1. Open the repository's **Actions** tab.
2. Select **Flutter APK**.
3. Open the latest successful run.
4. Download the **Child-Meal-Planner-APK** artifact.

The artifact contains a signed release APK when all Android signing secrets are
configured. Otherwise it contains a debug APK.

### Optional release signing

Add these repository secrets to produce a signed release APK:

- `ANDROID_KEYSTORE_BASE64` - base64-encoded upload keystore
- `KEYSTORE_PASSWORD`
- `KEY_ALIAS`
- `KEY_PASSWORD`

Without these secrets, the workflow builds a debug APK so the project remains
usable without signing credentials.
