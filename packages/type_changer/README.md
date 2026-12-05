# type_changer

CLI package to change the Flutter app display name and Android/iOS launcher icons.

## Commands

Run from the root Flutter project directory:

### Change App Name
```sh
dart run type_changer:change_name "PISSARDE"
# or
dart run type_changer:change_name --name "PISSARDE"
```

Updates:
- `android/app/src/main/AndroidManifest.xml` (`android:label`)
- `ios/Runner/Info.plist` (`CFBundleDisplayName`)
- `lib/core/app/app.dart` (`MaterialApp` `title`)

### Change App Logo
```sh
dart run type_changer:change_logo assets/images/logo.png
# or
dart run type_changer:change_logo --image assets/images/logo.png
```

Updates:
- `android/app/src/main/res/mipmap-*/ic_launcher.png` (`mdpi`, `hdpi`, `xhdpi`, `xxhdpi`, `xxxhdpi`)
- `ios/Runner/Assets.xcassets/AppIcon.appiconset/*` (all sizes in `Contents.json`, flattened onto a solid white RGB background)
