import 'dart:convert';

import 'package:flutter/services.dart';

/// Loads JSON and .env files bundled under a Flutter assets directory.
///
/// Example:
/// await MockDataManager.instance.load(path: 'assets/mock_data');
class MockDataManager {
  MockDataManager._();

  static final MockDataManager instance = MockDataManager._();

  final Map<String, dynamic> _jsonData = {};
  final Map<String, String> _envData = {};
  final Map<String, String> _textData = {};

  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  Map<String, dynamic> get jsonFiles =>
      Map.unmodifiable(_jsonData);

  Map<String, String> get environment =>
      Map.unmodifiable(_envData);

  /// Loads every bundled asset whose path starts with [path].
  ///
  /// [path] must be declared in pubspec.yaml. Nested directories should also
  /// be declared there when needed.
  ///
  /// Set [clearPrevious] to false to add/overwrite loaded entries without
  /// clearing the current cache.
  ///
  /// [delay] adds an optional delay after reading the files. It is useful
  /// when simulating startup loading, but does not delay each individual file.
  Future<void> load({
    String path = 'assets/mock_data',
    Duration delay = Duration.zero,
    bool clearPrevious = true,
  }) async {
    final rootPath = path.replaceAll(RegExp(r'/+$'), '');

    if (rootPath.isEmpty) {
      throw ArgumentError.value(path, 'path', 'Asset folder path is empty.');
    }

    if (clearPrevious) {
      _jsonData.clear();
      _envData.clear();
      _textData.clear();
      _isInitialized = false;
    }

    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);

    final assets = manifest
        .listAssets()
        .where((asset) => asset.startsWith('$rootPath/'))
        .toList()
      ..sort();

    if (assets.isEmpty) {
      throw StateError(
        'No bundled assets found under "$rootPath". '
        'Check pubspec.yaml and the asset folder path.',
      );
    }

    for (final assetPath in assets) {
      final content = await rootBundle.loadString(assetPath);
      final relativePath = assetPath.substring(rootPath.length + 1);

      _textData[relativePath] = content;

      if (relativePath.endsWith('.json')) {
        final key = relativePath.substring(0, relativePath.length - 5);
        _jsonData[key] = jsonDecode(content);
      } else if (relativePath == '.env' ||
          relativePath.endsWith('/.env')) {
        _envData.addAll(_parseEnv(content));
      }
    }

    if (delay > Duration.zero) {
      await Future.delayed(delay);
    }

    _isInitialized = true;
  }

  /// Returns parsed JSON by relative path, without the `.json` extension.
  ///
  /// Examples: `users`, `responses/login`.
  dynamic getJson(String path) {
    _ensureInitialized();

    if (!_jsonData.containsKey(path)) {
      throw StateError('Mock JSON not found: "$path".');
    }

    return _jsonData[path];
  }

  /// Returns parsed JSON cast to [T].
  T getJsonAs<T>(String path) => getJson(path) as T;

  /// Returns an environment value, or null if the key does not exist.
  String? getEnv(String key) {
    _ensureInitialized();
    return _envData[key];
  }

  /// Returns an environment value or [fallback] if it is missing.
  String getEnvOr(
    String key, {
    required String fallback,
  }) {
    return getEnv(key) ?? fallback;
  }

  /// Returns the original text of a loaded file.
  ///
  /// Examples: `users.json`, `responses/login.json`, `.env`.
  String? getText(String relativePath) {
    _ensureInitialized();
    return _textData[relativePath];
  }

  bool hasJson(String path) {
    _ensureInitialized();
    return _jsonData.containsKey(path);
  }

  List<String> get availableJsonFiles =>
      List.unmodifiable(_jsonData.keys);

  Map<String, String> _parseEnv(String content) {
    final result = <String, String>{};

    for (final line in const LineSplitter().convert(content)) {
      final trimmed = line.trim();

      if (trimmed.isEmpty || trimmed.startsWith('#')) {
        continue;
      }

      // Ignore optional "export " prefix.
      final normalized = trimmed.startsWith('export ')
          ? trimmed.substring(7).trimLeft()
          : trimmed;

      final separator = normalized.indexOf('=');
      if (separator <= 0) continue;

      final key = normalized.substring(0, separator).trim();
      var value = normalized.substring(separator + 1).trim();

      if (value.length >= 2) {
        final first = value[0];
        final last = value[value.length - 1];

        if ((first == '"' && last == '"') ||
            (first == "'" && last == "'")) {
          value = value.substring(1, value.length - 1);
        }
      }

      if (key.isNotEmpty) {
        result[key] = value;
      }
    }

    return result;
  }

  void _ensureInitialized() {
    if (!_isInitialized) {
      throw StateError(
        'MockDataManager has not been initialized. Call load() first.',
      );
    }
  }
}
