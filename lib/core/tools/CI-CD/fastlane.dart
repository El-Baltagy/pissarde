// lib/core/tools/CI-CD/fastlane.dart
import 'dart:io';

Future<void> main() async {
  print('🚀 Initializing Fastlane for Android and iOS...');

  // 1. Locate Ruby (or install via winget on Windows)
  final rubyBin = _findRubyBinPath();
  final hasRuby = rubyBin != null ||
      await _checkCommand('ruby') ||
      await _checkCommand('gem');

  if (!hasRuby && Platform.isWindows) {
    print('🔍 Ruby not found. Installing via winget...');
    final result = await Process.run(
      'winget',
      [
        'install',
        '-e',
        '--id',
        'RubyInstallerTeam.Ruby.3.2',
        '--accept-source-agreements',
        '--accept-package-agreements',
      ],
      runInShell: true,
    );
    if (result.exitCode == 0) {
      print('✅ Ruby installation triggered. Restart terminal/IDE then re-run this script.');
      return;
    } else {
      print('❌ Ruby install failed. Install manually from https://rubyinstaller.org/');
      print('ℹ️ Continuing with file generation only.');
    }
  }

  // 2. Ensure MSYS2 (required for native gems like fastlane on Windows)
  bool msysReady = false;
  if (rubyBin != null && Platform.isWindows) {
    msysReady = await _ensureMSYS2(rubyBin);
  } else if (!Platform.isWindows) {
    msysReady = true;
  }

  if (!msysReady && Platform.isWindows) {
    print('⚠️ MSYS2 could not be prepared. Fastlane installation may fail.');
  }

  // 3. Install Fastlane gem and Bundler (skip if already present)
  if (rubyBin != null || !Platform.isWindows) {
    if (!await _checkCommand('bundle', rubyBin: rubyBin)) {
      print('📦 Installing Bundler...');
      await _runCommand('gem', ['install', 'bundler'], rubyBin: rubyBin);
    } else {
      print('✅ Bundler already installed.');
    }

    if (!await _checkCommand('fastlane', rubyBin: rubyBin)) {
      print('📦 Installing Fastlane gem globally...');
      await _runCommand('gem', ['install', 'fastlane', '-NV'], rubyBin: rubyBin);
    } else {
      print('✅ Fastlane already installed.');
    }
  }

  // 4. Generate Android & iOS Fastlane configs
  await _setupAndroidFastlane(rubyBin: rubyBin);
  await _setupIosFastlane(rubyBin: rubyBin);

  // 5. Generate .env.template
  _generateEnvTemplate();

  print('\n\x1B[32m✅ Fastlane setup completed successfully!\x1B[0m');
  print('👉 Next steps:');
  print('1. Fill in the .env file (copy from .env.template).');
  print('2. Run "bundle install" in android/ and ios/ directories.');
  print('3. Run "fastlane distribute" (or "fastlane distribute flavor:prod") to deploy.');
}

String? _findRubyBinPath() {
  if (!Platform.isWindows) return null;

  try {
    final res = Process.runSync('where', ['ruby'], runInShell: true);
    if (res.exitCode == 0) {
      final line = res.stdout.toString().split('\n').first.trim();
      if (line.isNotEmpty) {
        return File(line).parent.path;
      }
    }
  } catch (_) {}

  const candidates = [
    r'C:\Ruby34-x64\bin',
    r'C:\Ruby33-x64\bin',
    r'C:\Ruby32-x64\bin',
    r'C:\Ruby31-x64\bin',
  ];
  for (final p in candidates) {
    if (Directory(p).existsSync()) return p;
  }
  return null;
}

Future<bool> _checkCommand(String cmd, {String? rubyBin}) async {
  try {
    final env = Map<String, String>.from(Platform.environment);
    if (rubyBin != null) {
      final sep = Platform.isWindows ? ';' : ':';
      env['PATH'] = '$rubyBin$sep${env['PATH']}';
    }
    final res = await Process.run(cmd, ['--version'], runInShell: true, environment: env);
    if (res.exitCode == 0) return true;

    if (cmd == 'fastlane' || cmd == 'bundle') {
      final gemName = cmd == 'bundle' ? 'bundler' : 'fastlane';
      final gemList = await Process.run('gem', ['list', '-i', gemName], runInShell: true, environment: env);
      return gemList.stdout.toString().trim() == 'true';
    }
    return false;
  } catch (_) {
    return false;
  }
}

Future<bool> _ensureMSYS2(String rubyBin) async {
  final env = Map<String, String>.from(Platform.environment);
  final sep = Platform.isWindows ? ';' : ':';

  const msysCandidates = [
    r'C:\msys64\mingw64\bin',
    r'C:\msys64\usr\bin',
    r'C:\msys64\ucrt64\bin',
    r'C:\Ruby32-x64\msys64\mingw64\bin',
    r'C:\Ruby32-x64\msys64\usr\bin',
    r'C:\Ruby32-x64\msys64\ucrt64\bin',
  ];

  var currentPath = env['PATH'] ?? '';
  for (final p in msysCandidates) {
    if (Directory(p).existsSync()) currentPath = '$p$sep$currentPath';
  }
  env['PATH'] = '$rubyBin$sep$currentPath';

  print('🔍 Checking for working C compiler (gcc)...');
  try {
    final gccCheck = await Process.run('gcc', ['--version'], runInShell: true, environment: env);
    if (gccCheck.exitCode == 0) {
      print('✅ C compiler (gcc) is ready.');
      return true;
    }
  } catch (_) {}

  print('\x1B[31m-------------------------------❌ Error: C compiler (gcc) not found or not working.-----------------------------\x1B[0m');
  print('🛠️  MANUAL FIX REQUIRED:');
  print('Please open a NEW PowerShell window and follow these steps:');
  print('\n1️⃣  Paste this to enable scripts:');
  print('\x1B[33mSet-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force\x1B[0m');
  print('\n2️⃣  Paste this to install build tools (choose option 2 then 3):');
  print('\x1B[33mridk install 2 3\x1B[0m');
  print('------------------------------------------------------------');

  stdout.write('\n👉 Have you completed the manual installation? (y/n): ');
  final response = stdin.readLineSync()?.toLowerCase();

  if (response == 'y') {
    print('🔄 Re-checking compiler...');
    final finalCheck = await Process.run('gcc', ['--version'], runInShell: true, environment: env);
    if (finalCheck.exitCode == 0) {
      print('✅ Compiler is now working!');
      return true;
    } else {
      print('❌ Compiler still not found. Please ensure ridk install finished successfully.');
    }
  }

  print('------------------------------------------------------------');
  print('💡 AUTO-FIX FAILED. Please ensure build tools are installed.');
  print('Manual command: ridk install 2 3');
  print('------------------------------------------------------------');

  return false;
}

Future<void> _runCommand(String cmd, List<String> args, {String? rubyBin, String? cwd}) async {
  final env = Map<String, String>.from(Platform.environment);
  final sep = Platform.isWindows ? ';' : ':';

  final extraPaths = <String>[];
  if (rubyBin != null) extraPaths.add(rubyBin);

  if (Platform.isWindows) {
    const msysCandidates = [
      r'C:\msys64\mingw64\bin',
      r'C:\msys64\usr\bin',
      r'C:\Ruby32-x64\msys64\mingw64\bin',
      r'C:\Ruby32-x64\msys64\usr\bin',
    ];
    for (final p in msysCandidates) {
      if (Directory(p).existsSync()) extraPaths.add(p);
    }
  }

  if (extraPaths.isNotEmpty) {
    env['PATH'] = '${extraPaths.join(sep)}$sep${env['PATH']}';
  }

  print('🏃 Running: $cmd ${args.join(' ')}');
  final result = await Process.run(cmd, args, runInShell: true, workingDirectory: cwd, environment: env);

  if (result.exitCode != 0) {
    print('⚠️ Error: ${result.stderr}');
  } else if (result.stdout.toString().isNotEmpty) {
    print(result.stdout);
  }
}

Future<void> _setupAndroidFastlane({String? rubyBin}) async {
  final fastfile = File('android/fastlane/Fastfile');
  if (fastfile.existsSync()) {
    print('✅ Android Fastlane already configured. Skipping setup.');
    return;
  }

  print('\n🤖 Configuring Android Fastlane...');
  final dir = Directory('android/fastlane');
  if (!dir.existsSync()) dir.createSync(recursive: true);

  File('android/Gemfile').writeAsStringSync('''source "https://rubygems.org"
gem "fastlane"
''');

  File('android/fastlane/Pluginfile').writeAsStringSync('''# Autogenerated by fastlane
gem 'fastlane-plugin-firebase_app_distribution'
''');

  File('android/fastlane/Appfile').writeAsStringSync('''json_key_file("../../service-account.json")
package_name(ENV["ANDROID_PACKAGE_NAME"] || "com.app.pissarde")
''');

  File('android/fastlane/Fastfile').writeAsStringSync('''default_platform(:android)

platform :android do
  desc "Build and upload to Firebase App Distribution"
  lane :distribute do |options|
    flavor = options[:flavor]
    app_id = flavor ? (ENV["FIREBASE_ANDROID_APP_ID_#{flavor.upcase}"] || ENV["FIREBASE_ANDROID_APP_ID"]) : ENV["FIREBASE_ANDROID_APP_ID"]

    unless app_id
      UI.user_error!("Missing FIREBASE_ANDROID_APP_ID")
    end

    if flavor && File.exist?("../../lib/core/tools/flavors/switch_default_flavor.dart")
      UI.message("🔄 Switching project to flavor: #{flavor}")
      sh("cd ../.. && dart lib/core/tools/flavors/switch_default_flavor.dart #{flavor}")
      sh("cd ../.. && flutter build apk --release --flavor #{flavor}")
      apk_path = "../../build/app/outputs/flutter-apk/app-#{flavor}-release.apk"
    else
      sh("cd ../.. && flutter build apk --release")
      apk_path = "../../build/app/outputs/flutter-apk/app-release.apk"
    end

    firebase_app_distribution(
      app: app_id,
      android_artifact_path: apk_path,
      release_notes: options[:notes] || "Automated build",
      testers_file: "../../testers.txt"
    )
  end
end
''');

  print('✅ Android Fastlane configured.');
  print('🔌 Installing plugins via Bundler for Android...');
  await _runCommand('bundle', ['install'], cwd: 'android', rubyBin: rubyBin);
}

Future<void> _setupIosFastlane({String? rubyBin}) async {
  final fastfile = File('ios/fastlane/Fastfile');
  if (fastfile.existsSync()) {
    print('✅ iOS Fastlane already configured. Skipping setup.');
    return;
  }

  print('\n🍎 Configuring iOS Fastlane...');
  final dir = Directory('ios/fastlane');
  if (!dir.existsSync()) dir.createSync(recursive: true);

  File('ios/Gemfile').writeAsStringSync('''source "https://rubygems.org"
gem "fastlane"
''');

  File('ios/fastlane/Pluginfile').writeAsStringSync('''# Autogenerated by fastlane
gem 'fastlane-plugin-firebase_app_distribution'
''');

  File('ios/fastlane/Appfile').writeAsStringSync('''app_identifier(ENV["IOS_BUNDLE_ID"] || "com.app.pissarde")
apple_id(ENV["APPLE_ID"])
itc_team_id(ENV["ITC_TEAM_ID"])
''');

  File('ios/fastlane/Fastfile').writeAsStringSync('''default_platform(:ios)

platform :ios do
  desc "Build and upload to Firebase App Distribution"
  lane :distribute do |options|
    flavor = options[:flavor]
    app_id = flavor ? (ENV["FIREBASE_IOS_APP_ID_#{flavor.upcase}"] || ENV["FIREBASE_IOS_APP_ID"]) : ENV["FIREBASE_IOS_APP_ID"]

    unless app_id
      UI.user_error!("Missing FIREBASE_IOS_APP_ID")
    end

    if flavor && File.exist?("../../lib/core/tools/flavors/switch_default_flavor.dart")
      UI.message("🔄 Switching project to flavor: #{flavor}")
      sh("cd ../.. && dart lib/core/tools/flavors/switch_default_flavor.dart #{flavor}")
      sh("cd ../.. && flutter build ipa --release --flavor #{flavor} --no-codesign")
    else
      sh("cd ../.. && flutter build ipa --release --no-codesign")
    end

    ipa_path = Dir["../../build/ios/ipa/*.ipa"].first

    firebase_app_distribution(
      app: app_id,
      ipa_path: ipa_path,
      release_notes: options[:notes] || "Automated build",
      testers_file: "../../testers.txt"
    )
  end
end
''');

  print('✅ iOS Fastlane configured.');
  print('🔌 Installing plugins via Bundler for iOS...');
  await _runCommand('bundle', ['install'], cwd: 'ios', rubyBin: rubyBin);
}

void _generateEnvTemplate() {
  const template = '''# Fastlane & Firebase Configuration Template
# Copy this to .env and fill in the values

# Firebase App IDs (Get these from Firebase Console)
FIREBASE_ANDROID_APP_ID_DEV=1:XXXXXXXXXXXX:android:XXXXXXXXXXXXXXXXXXXXXX
FIREBASE_ANDROID_APP_ID_PROD=1:XXXXXXXXXXXX:android:XXXXXXXXXXXXXXXXXXXXXX
FIREBASE_ANDROID_APP_ID=1:XXXXXXXXXXXX:android:XXXXXXXXXXXXXXXXXXXXXX

FIREBASE_IOS_APP_ID_DEV=1:XXXXXXXXXXXX:ios:XXXXXXXXXXXXXXXXXXXXXX
FIREBASE_IOS_APP_ID_PROD=1:XXXXXXXXXXXX:ios:XXXXXXXXXXXXXXXXXXXXXX
FIREBASE_IOS_APP_ID=1:XXXXXXXXXXXX:ios:XXXXXXXXXXXXXXXXXXXXXX

# Apple Credentials (For App Store/TestFlight - optional for App Distribution)
APPLE_ID=your-email@example.com
ITC_TEAM_ID=XXXXXXXXXX

# Package Names (Optional overrides)
ANDROID_PACKAGE_NAME=com.app.pissarde
IOS_BUNDLE_ID=com.app.pissarde
''';

  File('.env.template').writeAsStringSync(template);
  print('📝 Generated .env.template in root directory.');
}
