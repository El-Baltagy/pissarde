import 'dart:io';

Future<void> main() async {
  final envFile = File('.env');
  const androidPath = 'android/fastlane/.env';

  print('\n📝 Let\'s set up your Firebase App IDs.');
  print('You can find these in Firebase Console > Project Settings.');

  final buffer = StringBuffer()
    ..writeln('# Fastlane & Firebase Configuration')
    ..writeln('FIREBASE_ANDROID_APP_ID_DEV=replace_me_with_DEV_App_ID')
    ..writeln('FIREBASE_ANDROID_APP_ID_PROD=replace_me_with_PROD_App_ID')
    ..writeln('FIREBASE_ANDROID_APP_ID=replace_me_with_DEV_App_ID');

  final content = buffer.toString();

  // Write to root and to android/fastlane
  envFile.writeAsStringSync(content);

  final fastlaneEnv = File(androidPath);
  if (!fastlaneEnv.parent.existsSync()) {
    fastlaneEnv.parent.createSync(recursive: true);
  }
  fastlaneEnv.writeAsStringSync(content);

  print('\x1B[32m✅ Generated .env file in root and $androidPath\x1B[0m');
}
