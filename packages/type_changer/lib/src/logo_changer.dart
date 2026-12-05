import 'dart:convert';
import 'dart:io';

import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

/// Generates Android and iOS launcher icons from a source PNG image.
class LogoChanger {
  /// Creates a [LogoChanger] targeting [projectRoot].
  LogoChanger({String? projectRoot})
    : projectRoot = p.normalize(projectRoot ?? Directory.current.path);

  /// Root directory of the Flutter project.
  final String projectRoot;

  static const Map<String, int> _androidMipmapSizes = {
    'mipmap-mdpi': 48,
    'mipmap-hdpi': 72,
    'mipmap-xhdpi': 96,
    'mipmap-xxhdpi': 144,
    'mipmap-xxxhdpi': 192,
  };

  /// Updates Android and iOS launcher icons from [imagePath].
  ///
  /// Returns the list of generated icon file paths.
  Future<List<String>> changeLogo(String imagePath) async {
    final resolvedPath = p.isAbsolute(imagePath)
        ? p.normalize(imagePath)
        : p.normalize(p.join(projectRoot, imagePath));

    final sourceFile = File(resolvedPath);
    if (!await sourceFile.exists()) {
      throw FileSystemException('Logo image file not found.', resolvedPath);
    }

    final bytes = await sourceFile.readAsBytes();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      throw FormatException('Unable to decode image file: $resolvedPath');
    }

    final generatedFiles = <String>[];

    // Generate Android mipmap icons (preserving alpha channel).
    final resDir = Directory(
      p.join(projectRoot, 'android', 'app', 'src', 'main', 'res'),
    );
    if (await resDir.exists()) {
      for (final entry in _androidMipmapSizes.entries) {
        final folder = Directory(p.join(resDir.path, entry.key));
        if (!await folder.exists()) {
          await folder.create(recursive: true);
        }
        final outFile = File(p.join(folder.path, 'ic_launcher.png'));
        final resized = img.copyResize(
          decoded,
          width: entry.value,
          height: entry.value,
          interpolation: img.Interpolation.cubic,
        );
        await outFile.writeAsBytes(img.encodePng(resized));
        generatedFiles.add(outFile.path);
      }
    }

    // Generate iOS AppIcon set (flattened onto solid white RGB background).
    final appIconDir = Directory(
      p.join(
        projectRoot,
        'ios',
        'Runner',
        'Assets.xcassets',
        'AppIcon.appiconset',
      ),
    );
    final contentsFile = File(p.join(appIconDir.path, 'Contents.json'));
    if (await contentsFile.exists()) {
      final contentsJson =
          jsonDecode(await contentsFile.readAsString()) as Map<String, dynamic>;
      final images = contentsJson['images'] as List<dynamic>? ?? const [];

      final flattened = _flattenOnWhite(decoded);
      final writtenFilenames = <String>{};

      for (final item in images) {
        if (item is! Map<String, dynamic>) continue;
        final filename = item['filename'] as String?;
        final sizeStr = item['size'] as String?;
        final scaleStr = item['scale'] as String?;
        if (filename == null || sizeStr == null || scaleStr == null) continue;
        if (!writtenFilenames.add(filename)) continue;

        final parts = sizeStr.split('x');
        if (parts.length != 2) continue;
        final widthPt = double.tryParse(parts[0]);
        final heightPt = double.tryParse(parts[1]);
        final scale = int.tryParse(scaleStr.replaceAll('x', ''));
        if (widthPt == null || heightPt == null || scale == null) continue;

        final targetW = (widthPt * scale).round();
        final targetH = (heightPt * scale).round();

        final resized = img.copyResize(
          flattened,
          width: targetW,
          height: targetH,
          interpolation: img.Interpolation.cubic,
        );
        final outFile = File(p.join(appIconDir.path, filename));
        await outFile.writeAsBytes(img.encodePng(resized));
        generatedFiles.add(outFile.path);
      }
    }

    if (generatedFiles.isEmpty) {
      throw FileSystemException(
        'No Android res/ or iOS AppIcon.appiconset/Contents.json found.',
        projectRoot,
      );
    }

    return generatedFiles;
  }

  /// Composites [source] onto an opaque white RGB image to strip alpha.
  img.Image _flattenOnWhite(img.Image source) {
    final background = img.Image(
      width: source.width,
      height: source.height,
      numChannels: 3,
    );
    img.fill(background, color: img.ColorRgb8(255, 255, 255));
    return img.compositeImage(background, source);
  }
}
