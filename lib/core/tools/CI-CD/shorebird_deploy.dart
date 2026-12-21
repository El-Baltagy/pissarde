import 'dart:io';

/// Shorebird CLI installer, configurator, and auto-deploy script (patch / release).
///
/// Usage:
///   dart run lib/core/tools/CI-CD/shorebird_deploy.dart [options]
///
/// Options:
///   --patch               Create an OTA patch (default)
///   --release             Create a new Shorebird release
///   --platform=<target>   android | ios | all (default: android)
///   --flavor=<flavor>     Optional Flutter flavor
///   --release-version=<v> Optional release version for patch (e.g. 2.0.4+14)
///   --setup-ci            Generate .github/workflows/shorebird-patch.yml
///   --ci                  Non-interactive mode (uses SHOREBIRD_TOKEN & --no-confirm)
Future<void> main(List<String> args) async {
  print('🐦 === Shorebird Auto-Deploy & Patch Tool === 🐦\n');

  final isCi = args.contains('--ci') ||
      (Platform.environment['CI']?.toLowerCase() == 'true');
  final setupCiOnly = args.contains('--setup-ci');
  final hasActionArg = args.contains('--release') || args.contains('--patch');
  final platformArg = _readArgValue(args, '--platform');
  final flavor = _readArgValue(args, '--flavor');
  final releaseVersion = _readArgValue(args, '--release-version');

  if (setupCiOnly) {
    generateShorebirdWorkflow();
    return;
  }

  // 1. Ensure Shorebird CLI is installed first
  final shorebirdReady = await ensureShorebirdInstalled(isCi: isCi);
  if (!shorebirdReady) {
    exitCode = 1;
    return;
  }

  // 2. Ensure Shorebird is authenticated & initialized (shorebird.yaml exists)
  final configured = await ensureShorebirdConfigured(isCi: isCi);
  if (!configured) {
    exitCode = 1;
    return;
  }

  // 3. Ask patch or release, then target platform
  final isRelease = hasActionArg
      ? args.contains('--release')
      : (isCi ? false : _promptAction());
  final platform = platformArg ?? (isCi ? 'android' : _promptPlatform());

  // Resolve flavor if shorebird.yaml defines multiple flavors and --flavor wasn't passed
  var selectedFlavor = flavor;
  if ((selectedFlavor == null || selectedFlavor.isEmpty) && !isCi) {
    final yamlFlavors = _readFlavorsFromShorebirdYaml();
    if (yamlFlavors.isNotEmpty) {
      selectedFlavor = _promptSelectFlavor(yamlFlavors);
    }
  }

  // 3. Optionally generate GitHub Actions workflow if not present
  if (!isCi && !File('.github/workflows/shorebird-patch.yml').existsSync()) {
    stdout.write('\n👉 Generate GitHub Actions workflow for Shorebird auto-patch? (y/n): ');
    final answer = stdin.readLineSync()?.trim().toLowerCase();
    if (answer == 'y') {
      generateShorebirdWorkflow();
    }
  }

  // 4. Run patch or release for selected platform(s)
  final platforms = platform == 'all' ? ['android', 'ios'] : [platform];
  final command = isRelease ? 'release' : 'patch';

  for (final target in platforms) {
    print('\n🚀 Running "shorebird $command $target"...');
    final cmdArgs = <String>[command, target];

    if (selectedFlavor != null && selectedFlavor.isNotEmpty) {
      cmdArgs.addAll(['--flavor', selectedFlavor]);
    }
    if (!isRelease && releaseVersion != null && releaseVersion.isNotEmpty) {
      cmdArgs.addAll(['--release-version', releaseVersion]);
    }
    if (isCi) {
      cmdArgs.add('--no-confirm');
    }

    final exit = await _runShorebird(cmdArgs, inheritStdio: true);
    if (exit != 0) {
      print('\x1B[31m❌ "shorebird $command $target" failed with exit code $exit.\x1B[0m');
      if (!isRelease && !isCi) {
        stdout.write(
          '\n💡 If no release exists yet for $target, you must create one first.\n'
          '👉 Run "shorebird release $target" now? (y/n): ',
        );
        final runRelease = stdin.readLineSync()?.trim().toLowerCase();
        if (runRelease == 'y') {
          final releaseArgs = <String>['release', target];
          if (selectedFlavor != null && selectedFlavor.isNotEmpty) {
            releaseArgs.addAll(['--flavor', selectedFlavor]);
          }
          final releaseExit = await _runShorebird(releaseArgs, inheritStdio: true);
          if (releaseExit == 0) {
            print('\x1B[32m✅ "shorebird release $target" completed successfully!\x1B[0m');
            continue;
          }
          exitCode = releaseExit;
          return;
        }
      }
      exitCode = exit;
      return;
    }
    print('\x1B[32m✅ "shorebird $command $target" completed successfully!\x1B[0m');
  }
}

/// Checks if Shorebird CLI is installed; installs it if missing.
Future<bool> ensureShorebirdInstalled({bool isCi = false}) async {
  print('🔍 Checking Shorebird CLI...');
  if (await _isShorebirdAvailable()) {
    print('✅ Shorebird CLI is already installed.');
    return true;
  }

  print('⚠️ Shorebird CLI not found. Installing...');
  if (!isCi) {
    stdout.write('👉 Install Shorebird CLI now? (y/n): ');
    final confirm = stdin.readLineSync()?.trim().toLowerCase();
    if (confirm != 'y') {
      print('🛑 Installation cancelled.');
      return false;
    }
  }

  int installExit;
  if (Platform.isWindows) {
    final process = await Process.start(
      'powershell',
      [
        '-NoProfile',
        '-ExecutionPolicy',
        'Bypass',
        '-Command',
        "Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force; iwr -UseBasicParsing 'https://raw.githubusercontent.com/shorebirdtech/install/main/install.ps1' | iex",
      ],
      runInShell: true,
      mode: ProcessStartMode.inheritStdio,
    );
    installExit = await process.exitCode;
  } else {
    final process = await Process.start(
      'sh',
      [
        '-c',
        "curl --proto '=https' --tlsv1.2 https://raw.githubusercontent.com/shorebirdtech/install/main/install.sh -sSf | sh",
      ],
      runInShell: true,
      mode: ProcessStartMode.inheritStdio,
    );
    installExit = await process.exitCode;
  }

  if (installExit != 0) {
    print('\x1B[31m❌ Failed to install Shorebird CLI (exit code $installExit).\x1B[0m');
    return false;
  }

  if (await _isShorebirdAvailable()) {
    print('\x1B[32m✅ Shorebird CLI installed successfully!\x1B[0m');
    return true;
  }

  print('⚠️ Shorebird installed, but not yet visible in PATH. Restart your terminal or add ${_shorebirdBinDir()} to PATH.');
  return false;
}

/// Checks if `shorebird.yaml` exists and Shorebird auth is configured.
Future<bool> ensureShorebirdConfigured({bool isCi = false}) async {
  final yamlFile = File('shorebird.yaml');
  if (yamlFile.existsSync()) {
    print('✅ shorebird.yaml found.');
    return true;
  }

  print('⚠️ shorebird.yaml not found — Shorebird is not initialized in this project.');
  if (isCi) {
    print('\x1B[31m❌ Run "shorebird init" locally first and commit shorebird.yaml before running in CI.\x1B[0m');
    return false;
  }

  stdout.write('👉 Log in (if needed) and run "shorebird init" now? (y/n): ');
  final confirm = stdin.readLineSync()?.trim().toLowerCase();
  if (confirm != 'y') {
    print('🛑 Configuration cancelled.');
    return false;
  }

  // Check login status; run `shorebird login` if needed
  final whoamiExit = await _runShorebird(['whoami'], inheritStdio: false);
  if (whoamiExit != 0) {
    print('🔑 Logging in to Shorebird...');
    final loginExit = await _runShorebird(['login'], inheritStdio: true);
    if (loginExit != 0) {
      print('\x1B[31m❌ Shorebird login failed.\x1B[0m');
      return false;
    }
  }

  print('⚙️ Initializing Shorebird in project...');
  final detectedFlavors = _detectProjectFlavors();
  var isMultiFlavored = false;

  if (detectedFlavors.isNotEmpty) {
    print('\n🔍 Detected flavors in project: ${detectedFlavors.join(', ')}');
    print('How would you like to configure Shorebird?');
    print('  1) Single app (create only one Shorebird app)');
    print('  2) Multi-flavored app (create Shorebird app per flavor)');
    stdout.write('👉 Choice [1-2]: ');
    final modeChoice = stdin.readLineSync()?.trim();
    isMultiFlavored = modeChoice == '2';
  } else {
    print('\n📱 No product flavors detected — creating a single Shorebird app.');
    stdout.write('👉 Is your app multi-flavored anyway? (y/n, default n): ');
    final multiAnswer = stdin.readLineSync()?.trim().toLowerCase();
    isMultiFlavored = multiAnswer == 'y';
  }

  final initArgs = <String>['init'];
  if (!isMultiFlavored) {
    stdout.write('👉 App display name (press Enter for default): ');
    final displayName = stdin.readLineSync()?.trim();
    if (displayName != null && displayName.isNotEmpty) {
      initArgs.addAll(['--display-name', displayName]);
    }
  } else {
    print('ℹ️ Shorebird init will register apps for your configured flavors.');
  }

  final initExit = await _runShorebird(initArgs, inheritStdio: true);
  if (initExit != 0 || !yamlFile.existsSync()) {
    print('\x1B[31m❌ "shorebird init" did not complete or shorebird.yaml was not created.\x1B[0m');
    return false;
  }

  if (!isMultiFlavored) {
    _stripFlavorsIfSingleApp(yamlFile);
  }

  print('\x1B[32m✅ Shorebird configured (shorebird.yaml created).\x1B[0m');
  return true;
}

/// Detects flavors from `android/app/build.gradle*` or `lib/main_*.dart`.
List<String> _detectProjectFlavors() {
  final flavors = <String>{};

  for (final path in ['android/app/build.gradle.kts', 'android/app/build.gradle']) {
    final file = File(path);
    if (!file.existsSync()) continue;
    final content = file.readAsStringSync();
    final blockMatch = RegExp(r'productFlavors\s*\{([\s\S]*?)\n\s*\}').firstMatch(content);
    if (blockMatch != null) {
      final block = blockMatch.group(1) ?? '';
      for (final m in RegExp(r'(?:create\("([a-zA-Z0-9_]+)"\)|([a-zA-Z0-9_]+)\s*\{)').allMatches(block)) {
        final name = m.group(1) ?? m.group(2);
        if (name != null && name.isNotEmpty) flavors.add(name);
      }
    }
  }

  final libDir = Directory('lib');
  if (libDir.existsSync()) {
    for (final entity in libDir.listSync()) {
      if (entity is File) {
        final name = entity.uri.pathSegments.last;
        final match = RegExp(r'^main_([a-zA-Z0-9_]+)\.dart$').firstMatch(name);
        if (match != null) {
          flavors.add(match.group(1)!);
        }
      }
    }
  }

  return flavors.toList();
}

/// Reads flavor keys from `shorebird.yaml` if a `flavors:` section exists.
List<String> _readFlavorsFromShorebirdYaml() {
  final file = File('shorebird.yaml');
  if (!file.existsSync()) return [];
  final lines = file.readAsLinesSync();
  final flavors = <String>[];
  var inFlavors = false;
  for (final line in lines) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
    if (trimmed == 'flavors:') {
      inFlavors = true;
      continue;
    }
    if (inFlavors) {
      if (!line.startsWith(' ') && !line.startsWith('\t')) break;
      final keyMatch = RegExp(r'^\s+([a-zA-Z0-9_-]+)\s*:').firstMatch(line);
      if (keyMatch != null) {
        flavors.add(keyMatch.group(1)!);
      }
    }
  }
  return flavors;
}

String? _promptSelectFlavor(List<String> flavors) {
  print('\n🎯 Multiple flavors found in shorebird.yaml:');
  for (var i = 0; i < flavors.length; i++) {
    print('  ${i + 1}) ${flavors[i]}');
  }
  stdout.write('👉 Select flavor [1-${flavors.length}] (or Enter for default): ');
  final raw = stdin.readLineSync()?.trim();
  if (raw == null || raw.isEmpty) return null;
  final idx = int.tryParse(raw);
  if (idx != null && idx >= 1 && idx <= flavors.length) {
    return flavors[idx - 1];
  }
  return null;
}

void _stripFlavorsIfSingleApp(File yamlFile) {
  final lines = yamlFile.readAsLinesSync();
  final idx = lines.indexWhere((l) => l.trim() == 'flavors:');
  if (idx == -1) return;
  final kept = <String>[];
  for (var i = 0; i < lines.length; i++) {
    if (i == idx) {
      i++;
      while (i < lines.length && (lines[i].startsWith(' ') || lines[i].startsWith('\t'))) {
        i++;
      }
      i--;
      continue;
    }
    kept.add(lines[i]);
  }
  yamlFile.writeAsStringSync('${kept.join('\n')}\n');
}

/// Generates `.github/workflows/shorebird-patch.yml` for automated OTA patches.
void generateShorebirdWorkflow() {
  final workflowDir = Directory('.github/workflows');
  if (!workflowDir.existsSync()) workflowDir.createSync(recursive: true);

  final file = File('.github/workflows/shorebird-patch.yml');
  file.writeAsStringSync('''name: Shorebird OTA Patch

on:
  push:
    branches: [ production ]
  workflow_dispatch:
    inputs:
      platform:
        description: 'Target platform (android, ios, all)'
        required: true
        default: 'android'
        type: choice
        options:
          - android
          - ios
          - all

jobs:
  shorebird-patch:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v4

      - name: Setup Flutter
        uses: subosito/flutter-action@v2
        with:
          channel: 'stable'
          cache: true

      - name: Setup Shorebird
        uses: shorebirdtech/setup-shorebird@v1

      - name: Install Dependencies
        run: flutter pub get

      - name: Deploy Shorebird Patch (Android)
        if: \${{ github.event.inputs.platform != 'ios' }}
        run: shorebird patch android --no-confirm
        env:
          SHOREBIRD_TOKEN: \${{ secrets.SHOREBIRD_TOKEN }}
''');

  print('✅ Generated .github/workflows/shorebird-patch.yml');
  print('\n------------------------------------------------------------');
  print('🐦 GITHUB SECRET REQUIRED FOR SHOREBIRD:');
  print('1. Run locally: shorebird login:ci');
  print('2. Add secret SHOREBIRD_TOKEN in GitHub Repo > Settings > Secrets.');
  print('------------------------------------------------------------\n');
}

String _shorebirdBinDir() {
  final home = Platform.environment['USERPROFILE'] ??
      Platform.environment['HOME'] ??
      '';
  final sep = Platform.pathSeparator;
  return '$home$sep.shorebird${sep}bin';
}

Map<String, String> _envWithShorebird() {
  final env = Map<String, String>.from(Platform.environment);
  final binDir = _shorebirdBinDir();
  if (Directory(binDir).existsSync()) {
    final sep = Platform.isWindows ? ';' : ':';
    env['PATH'] = '$binDir$sep${env['PATH'] ?? ''}';
  }
  return env;
}

Future<bool> _isShorebirdAvailable() async {
  try {
    final res = await Process.run(
      'shorebird',
      ['--version'],
      runInShell: true,
      environment: _envWithShorebird(),
    );
    return res.exitCode == 0;
  } catch (_) {
    return false;
  }
}

Future<int> _runShorebird(
  List<String> args, {
  required bool inheritStdio,
}) async {
  final env = _envWithShorebird();
  if (inheritStdio) {
    final process = await Process.start(
      'shorebird',
      args,
      runInShell: true,
      environment: env,
      mode: ProcessStartMode.inheritStdio,
    );
    return await process.exitCode;
  } else {
    final res = await Process.run(
      'shorebird',
      args,
      runInShell: true,
      environment: env,
    );
    return res.exitCode;
  }
}

String? _readArgValue(List<String> args, String prefix) {
  for (final arg in args) {
    if (arg.startsWith('$prefix=')) {
      return arg.substring(prefix.length + 1);
    }
  }
  return null;
}

bool _promptAction() {
  print('\nWhat would you like to run?');
  print('  1) patch (OTA update - default)');
  print('  2) release (new binary build)');
  stdout.write('👉 Choice [1-2]: ');
  final choice = stdin.readLineSync()?.trim();
  return choice == '2';
}

String _promptPlatform() {
  print('\nSelect target platform:');
  print('  1) android (default)');
  print('  2) ios');
  print('  3) all');
  stdout.write('👉 Choice [1-3]: ');
  final choice = stdin.readLineSync()?.trim();
  switch (choice) {
    case '2':
      return 'ios';
    case '3':
      return 'all';
    default:
      return 'android';
  }
}
