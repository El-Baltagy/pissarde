import 'dart:convert';
import 'dart:io';

/// Merges keys from new localization JSON file(s) into existing/old JSON file(s),
/// then updates `assets/l10n/translations.csv` by running `json_to_csv.dart`.
///
/// Behavior for each key in a new JSON file (excluding `@@locale`):
/// - If the key exists in the old JSON file, its value is replaced.
/// - If the key does not exist in the old JSON file, it is added as a new key.
/// - Keys that only exist in the old JSON file are preserved.
///
/// Usage:
///   dart run lib/core/tools/localization/merge_json_to_csv.dart [newDirOrFile] [oldDirOrFile]
///
/// Defaults:
///   newDirOrFile = assets/Pissarde_Team_Localization_Final
///   oldDirOrFile = assets/l10n
Future<void> main(List<String> args) async {
  final newPath = args.isNotEmpty
      ? args[0]
      : 'assets/Pissarde_Team_Localization_Final';
  final oldPath = args.length > 1 ? args[1] : 'assets/l10n';

  final newType = FileSystemEntity.typeSync(newPath);
  if (newType == FileSystemEntityType.notFound) {
    stderr.writeln('❌ Source path not found: $newPath');
    exit(1);
  }

  final List<({File newFile, File oldFile})> pairs = [];

  if (newType == FileSystemEntityType.file) {
    final newFile = File(newPath);
    final oldType = FileSystemEntity.typeSync(oldPath);
    final oldFile = oldType == FileSystemEntityType.directory
        ? File('$oldPath/${_basename(newFile.path)}')
        : File(oldPath);
    pairs.add((newFile: newFile, oldFile: oldFile));
  } else if (newType == FileSystemEntityType.directory) {
    final newDir = Directory(newPath);
    final oldDir = Directory(oldPath);
    if (!oldDir.existsSync()) {
      oldDir.createSync(recursive: true);
    }

    final jsonFiles = newDir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.toLowerCase().endsWith('.json'))
        .toList()
      ..sort((a, b) => a.path.compareTo(b.path));

    if (jsonFiles.isEmpty) {
      stderr.writeln('❌ No .json files found in directory: $newPath');
      exit(1);
    }

    for (final newFile in jsonFiles) {
      final fileName = _basename(newFile.path);
      pairs.add((newFile: newFile, oldFile: File('${oldDir.path}/$fileName')));
    }
  } else {
    stderr.writeln('❌ Unsupported source path type: $newPath');
    exit(1);
  }

  final Set<String> processedLangs = {};

  for (final pair in pairs) {
    final lang = _mergeJsonFile(newFile: pair.newFile, oldFile: pair.oldFile);
    if (lang != null && lang.isNotEmpty) {
      processedLangs.add(lang);
    }
  }

  if (processedLangs.isEmpty) {
    stderr.writeln('⚠️ No language codes detected; skipping json_to_csv.dart.');
    return;
  }

  stdout.writeln('\n🔄 Running json_to_csv.dart for: ${processedLangs.join(', ')}');
  for (final lang in processedLangs) {
    final result = await Process.run(
      'dart',
      ['run', 'lib/core/tools/localization/json_to_csv.dart', lang],
    );

    if (result.stdout.toString().isNotEmpty) {
      stdout.write(result.stdout);
    }
    if (result.exitCode != 0) {
      stderr.writeln('❌ json_to_csv.dart failed for "$lang":');
      stderr.write(result.stderr);
      exit(result.exitCode);
    }
  }

  stdout.writeln('\n✅ Merge and CSV sync completed successfully.');
}

/// Merges a single [newFile] into [oldFile] and returns the detected language code.
String? _mergeJsonFile({required File newFile, required File oldFile}) {
  final newMap = _readJsonMap(newFile);
  final oldMap = oldFile.existsSync() ? _readJsonMap(oldFile) : <String, dynamic>{};

  final locale = _resolveLocale(newMap, oldMap, newFile);
  int replacedCount = 0;
  int addedCount = 0;

  for (final entry in newMap.entries) {
    if (entry.key == '@@locale') continue;

    if (oldMap.containsKey(entry.key)) {
      replacedCount++;
    } else {
      addedCount++;
    }
    oldMap[entry.key] = entry.value;
  }

  final preservedCount = oldMap.keys
      .where((k) => k != '@@locale' && !newMap.containsKey(k))
      .length;

  final sortedEntries = oldMap.entries
      .where((e) => e.key != '@@locale')
      .toList()
    ..sort((a, b) => a.key.compareTo(b.key));

  final Map<String, dynamic> outputMap = {
    if (locale != null && locale.isNotEmpty) '@@locale': locale,
    for (final entry in sortedEntries) entry.key: entry.value,
  };

  if (!oldFile.parent.existsSync()) {
    oldFile.parent.createSync(recursive: true);
  }

  const encoder = JsonEncoder.withIndent('  ');
  oldFile.writeAsStringSync('${encoder.convert(outputMap)}\n', encoding: utf8);

  stdout.writeln(
    '✅ Merged ${newFile.path} -> ${oldFile.path} '
    '(replaced: $replacedCount, added: $addedCount, preserved: $preservedCount, '
    'total: ${sortedEntries.length})',
  );
  return locale;
}

/// Reads and parses a JSON object file into a mutable map.
Map<String, dynamic> _readJsonMap(File file) {
  final raw = file.readAsStringSync(encoding: utf8);
  final decoded = jsonDecode(raw);
  if (decoded is! Map) {
    throw FormatException('Expected JSON object in ${file.path}');
  }
  return Map<String, dynamic>.from(decoded);
}

/// Extracts the locale from `@@locale` or from the filename (`app_<lang>.json`).
String? _resolveLocale(
  Map<String, dynamic> newMap,
  Map<String, dynamic> oldMap,
  File file,
) {
  final fromNew = (newMap['@@locale'] ?? '').toString().trim();
  if (fromNew.isNotEmpty) return fromNew;

  final fromOld = (oldMap['@@locale'] ?? '').toString().trim();
  if (fromOld.isNotEmpty) return fromOld;

  final match = RegExp(r'app_(.+)\.json$').firstMatch(_basename(file.path));
  return match?.group(1);
}

/// Returns the filename segment of [path] across Windows and POSIX separators.
String _basename(String path) => path.split(RegExp(r'[/\\]')).last;
