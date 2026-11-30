import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:newf/core/shared/methods/print.dart';

class CodegenLoader extends RootBundleAssetLoader {
  CodegenLoader._internal();

  static final CodegenLoader _instance = CodegenLoader._internal();

  factory CodegenLoader() => _instance;

  final Map<String, Map<String, dynamic>> _cache = {};
  static final Map<String, String> _localeAssetPaths = {};

  static const String assetTranslationsPath = 'assets/l10n';
  static List<Locale> supportedLocales = [];

  static Locale get fallBackLocale {
    if (supportedLocales.isEmpty) return const Locale('en');
    return supportedLocales.firstWhere(
      (l) => l.languageCode == 'tr',
      orElse: () => supportedLocales.first,
    );
  }

  Locale _currentLocale = const Locale('tr');
  Locale get currentLocale => _currentLocale;

  void setLocale(Locale locale) {
    _currentLocale = locale;
  }

  /// Parses filenames like `app_ar.json`, `en.json`, `app_en_US.json`, or `en-US.json`
  /// into a [Locale].
  static Locale? _parseLocaleFromPath(String filePath) {
    final fileName = filePath.split('/').last;
    if (!fileName.endsWith('.json')) return null;

    var base = fileName.substring(0, fileName.length - '.json'.length);
    if (base.startsWith('app_')) {
      base = base.substring('app_'.length);
    }
    if (base.isEmpty) return null;

    final parts = base.split(RegExp(r'[_-]')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return null;

    return parts.length >= 2
        ? Locale(parts[0], parts[1])
        : Locale(parts[0]);
  }

  static Future<void> init() async {
    _localeAssetPaths.clear();
    final discovered = <Locale>[];

    try {
      final assetManifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      final localeFiles = assetManifest
          .listAssets()
          .where(
            (path) =>
                path.startsWith('$assetTranslationsPath/') &&
                path.endsWith('.json'),
          )
          .toList()
        ..sort();

      for (final filePath in localeFiles) {
        final locale = _parseLocaleFromPath(filePath);
        if (locale == null) continue;

        final key = locale.toLanguageTag();
        if (!_localeAssetPaths.containsKey(key)) {
          _localeAssetPaths[key] = filePath;
          _localeAssetPaths.putIfAbsent(locale.languageCode, () => filePath);
          discovered.add(locale);
        }
      }
    } catch (e) {
      PrintHelper().ordinaryPrint('Error loading asset manifest: $e');
    }

    supportedLocales = discovered;
    _instance.setLocale(fallBackLocale);
  }

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    final cacheKey = locale.toLanguageTag();
    if (_cache.containsKey(cacheKey)) {
      return _cache[cacheKey]!;
    }

    final assetPath =
        _localeAssetPaths[cacheKey] ??
        _localeAssetPaths[locale.languageCode] ??
        '$assetTranslationsPath/app_${locale.languageCode}.json';

    final jsonString = await rootBundle.loadString(assetPath);
    final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
    _cache[cacheKey] = jsonMap;
    return jsonMap;
  }
}
