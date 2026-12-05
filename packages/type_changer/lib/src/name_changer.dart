import 'dart:io';

import 'package:path/path.dart' as p;

/// Updates the application display name across Android, iOS, and Flutter files.
class NameChanger {
  /// Creates a [NameChanger] targeting [projectRoot].
  NameChanger({String? projectRoot})
    : projectRoot = p.normalize(projectRoot ?? Directory.current.path);

  /// Root directory of the Flutter project.
  final String projectRoot;

  /// Updates the app name to [name] and returns the list of modified file paths.
  Future<List<String>> changeName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'App name cannot be empty.');
    }

    final updatedFiles = <String>[];

    final manifestFile = File(
      p.join(projectRoot, 'android', 'app', 'src', 'main', 'AndroidManifest.xml'),
    );
    if (await manifestFile.exists()) {
      final content = await manifestFile.readAsString();
      final escaped = _escapeXml(trimmed);
      final updated = content.replaceFirstMapped(
        RegExp(r'android:label="[^"]*"'),
        (_) => 'android:label="$escaped"',
      );
      if (updated != content) {
        await manifestFile.writeAsString(updated);
      }
      updatedFiles.add(manifestFile.path);
    }

    final plistFile = File(p.join(projectRoot, 'ios', 'Runner', 'Info.plist'));
    if (await plistFile.exists()) {
      final content = await plistFile.readAsString();
      final escaped = _escapeXml(trimmed);
      final updated = content.replaceFirstMapped(
        RegExp(
          r'(<key>CFBundleDisplayName</key>\s*<string>)([^<]*)(</string>)',
        ),
        (match) => '${match.group(1)}$escaped${match.group(3)}',
      );
      if (updated != content) {
        await plistFile.writeAsString(updated);
      }
      updatedFiles.add(plistFile.path);
    }

    final appDartFile = File(p.join(projectRoot, 'lib', 'core', 'app', 'app.dart'));
    if (await appDartFile.exists()) {
      final content = await appDartFile.readAsString();
      final escaped = trimmed.replaceAll("'", r"\'");
      final updated = content.replaceFirstMapped(
        RegExp(r'''(title:\s*)(['"])([^'"]*)(['"])'''),
        (match) => "${match.group(1)}'$escaped'",
      );
      if (updated != content) {
        await appDartFile.writeAsString(updated);
      }
      updatedFiles.add(appDartFile.path);
    }

    if (updatedFiles.isEmpty) {
      throw FileSystemException(
        'No AndroidManifest.xml, Info.plist, or lib/core/app/app.dart found.',
        projectRoot,
      );
    }

    return updatedFiles;
  }

  String _escapeXml(String value) => value
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;');
}
