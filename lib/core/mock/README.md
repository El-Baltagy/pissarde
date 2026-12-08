# Flutter Mock Data Manager

A small, dependency-free utility for loading bundled `.env` and `.json` files from a Flutter asset directory. It is useful for local development, mock repositories, and simulating API response delays.

## 1. Requirements

- Flutter project
- Dart SDK compatible with your Flutter version
- No third-party package is required

## 2. Copy the files

Copy these into your Flutter project:

- `lib/core/mock/mock_data_manager.dart` → same path in your project
- `assets/mock_data/` → your project's `assets/mock_data/`

You can rename the asset directory, but use the same path when configuring `pubspec.yaml` and calling `load()`.

## 3. Register assets

Add the following under the `flutter:` section in `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/mock_data/
    - assets/mock_data/responses/
```

Keep your existing Flutter configuration. If you add more nested directories, declare each directory as an asset directory too.

Then run:

```bash
flutter pub get
```

## 4. Initialize before `runApp`

```dart
import 'package:flutter/material.dart';
import 'core/mock/mock_data_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await MockDataManager.instance.load(
    path: 'assets/mock_data',
  );

  runApp(const MyApp());
}
```

To simulate an additional startup delay:

```dart
await MockDataManager.instance.load(
  path: 'assets/mock_data',
  delay: const Duration(seconds: 2),
);
```

The delay is applied after assets have been loaded. It is intended for simulating startup/loading behavior, not per-request network latency.

## 5. Read JSON files

The JSON key is the file's relative path without `.json`.

```dart
final mock = MockDataManager.instance;

// assets/mock_data/users.json
final users = mock.getJsonAs<List<dynamic>>('users');

// assets/mock_data/responses/login.json
final login = mock.getJsonAs<Map<String, dynamic>>(
  'responses/login',
);

// Check whether a JSON file was loaded.
if (mock.hasJson('responses/profile')) {
  final profile = mock.getJson('responses/profile');
}

// See all loaded JSON keys.
final paths = mock.availableJsonFiles;
```

Nested directories are represented with `/` in the key. For example, `assets/mock_data/api/v1/users.json` is accessed with `api/v1/users`.

## 6. Read `.env` values

Example `assets/mock_data/.env`:

```env
API_BASE_URL=https://example.com/api
MOCK_MODE=true
REQUEST_DELAY=1500
```

Usage:

```dart
final mock = MockDataManager.instance;

final baseUrl = mock.getEnv('API_BASE_URL');
final mockMode = mock.getEnv('MOCK_MODE');

final delay = int.tryParse(
  mock.getEnvOr('REQUEST_DELAY', fallback: '1000'),
) ?? 1000;
```

The built-in parser supports comments, blank lines, `KEY=VALUE`, quoted values, and an optional `export ` prefix. It does not implement variable interpolation, multiline values, or shell escape processing.

## 7. Simulate an API response

```dart
class MockAuthRepository {
  Future<Map<String, dynamic>> login() async {
    final mock = MockDataManager.instance;

    final delayMs = int.tryParse(
      mock.getEnvOr('REQUEST_DELAY', fallback: '1000'),
    ) ?? 1000;

    await Future.delayed(Duration(milliseconds: delayMs));

    return mock.getJsonAs<Map<String, dynamic>>(
      'responses/login',
    );
  }
}
```

Your BLoC/Cubit can call this repository just like a real repository. Keep the mock-vs-real decision inside the data/repository layer rather than in widgets.

## 8. Reload or use another folder

```dart
await MockDataManager.instance.load(
  path: 'assets/mock_data',
);
```

To load another declared asset folder:

```dart
await MockDataManager.instance.load(
  path: 'assets/another_mock_set',
);
```

By default, `load()` clears the previously loaded cache. Set `clearPrevious: false` to merge/overwrite entries instead.

## 9. Available methods

| API | Description |
|---|---|
| `load(path:, delay:, clearPrevious:)` | Load files from a declared asset directory |
| `getJson(path)` | Return parsed JSON |
| `getJsonAs<T>(path)` | Return parsed JSON cast to `T` |
| `getEnv(key)` | Return an environment value or `null` |
| `getEnvOr(key, fallback:)` | Return a value or fallback |
| `getText(path)` | Return original text for a loaded file |
| `hasJson(path)` | Check whether a JSON key exists |
| `availableJsonFiles` | List loaded JSON keys |
| `jsonFiles` | Read-only view of loaded JSON data |
| `environment` | Read-only view of parsed environment values |
| `isInitialized` | Whether loading has completed |

## 10. Important notes

- Flutter assets are bundled at build time. This utility reads assets included in the app; it cannot discover arbitrary files added to the device after installation.
- Flutter does not provide normal filesystem directory listing for bundled assets. This implementation uses `AssetManifest` to discover declared/bundled asset paths.
- Declare the root and nested asset directories in `pubspec.yaml`.
- JSON parsing errors are thrown during `load()`. Fix invalid JSON before running the app.
- Do not put passwords, private API keys, production tokens, or other secrets in asset `.env` files. App assets can be extracted from a distributed application.
- The example data is for development only. Replace it with your own mock responses.
