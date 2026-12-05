import 'dart:convert';
import 'dart:io';

import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:type_changer/type_changer.dart';

void main() {
  group('NameChanger & runChangeNameCli', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('type_changer_name_');
      final manifest = File(
        p.join(tempDir.path, 'android', 'app', 'src', 'main', 'AndroidManifest.xml'),
      );
      await manifest.create(recursive: true);
      await manifest.writeAsString('<application android:label="old_app" />');

      final plist = File(p.join(tempDir.path, 'ios', 'Runner', 'Info.plist'));
      await plist.create(recursive: true);
      await plist.writeAsString(
        '<dict>\n    <key>CFBundleDisplayName</key>\n    <string>OldApp</string>\n</dict>',
      );

      final appDart = File(p.join(tempDir.path, 'lib', 'core', 'app', 'app.dart'));
      await appDart.create(recursive: true);
      await appDart.writeAsString("MaterialApp.router(\n  title: 'old_app',\n)");
    });

    tearDown(() async {
      await tempDir.delete(recursive: true);
    });

    test('updates Android, iOS, and Flutter app name', () async {
      final out = StringBuffer();
      final err = StringBuffer();
      final code = await runChangeNameCli(
        ['--project', tempDir.path, 'PISSARDE'],
        out: out,
        err: err,
      );

      expect(code, 0);
      expect(err.toString(), isEmpty);

      final manifest = await File(
        p.join(tempDir.path, 'android', 'app', 'src', 'main', 'AndroidManifest.xml'),
      ).readAsString();
      expect(manifest, contains('android:label="PISSARDE"'));

      final plist = await File(
        p.join(tempDir.path, 'ios', 'Runner', 'Info.plist'),
      ).readAsString();
      expect(plist, contains('<string>PISSARDE</string>'));

      final appDart = await File(
        p.join(tempDir.path, 'lib', 'core', 'app', 'app.dart'),
      ).readAsString();
      expect(appDart, contains("title: 'PISSARDE'"));
    });

    test('returns usage exit code 64 when name is missing', () async {
      final out = StringBuffer();
      final err = StringBuffer();
      final code = await runChangeNameCli([], out: out, err: err);

      expect(code, 64);
      expect(err.toString(), contains('Missing required app name'));
    });
  });

  group('LogoChanger & runChangeLogoCli', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('type_changer_logo_');
      final resDir = Directory(
        p.join(tempDir.path, 'android', 'app', 'src', 'main', 'res'),
      );
      await resDir.create(recursive: true);

      final appIconDir = Directory(
        p.join(
          tempDir.path,
          'ios',
          'Runner',
          'Assets.xcassets',
          'AppIcon.appiconset',
        ),
      );
      await appIconDir.create(recursive: true);
      await File(p.join(appIconDir.path, 'Contents.json')).writeAsString(
        jsonEncode({
          'images': [
            {
              'size': '20x20',
              'idiom': 'iphone',
              'filename': 'Icon-App-20x20@2x.png',
              'scale': '2x',
            },
            {
              'size': '1024x1024',
              'idiom': 'ios-marketing',
              'filename': 'Icon-App-1024x1024@1x.png',
              'scale': '1x',
            },
          ],
        }),
      );

      final sourceImg = img.Image(width: 128, height: 128, numChannels: 4);
      img.fill(sourceImg, color: img.ColorRgba8(100, 50, 75, 255));
      final logoFile = File(p.join(tempDir.path, 'logo.png'));
      await logoFile.writeAsBytes(img.encodePng(sourceImg));
    });

    tearDown(() async {
      await tempDir.delete(recursive: true);
    });

    test('generates Android mipmaps and opaque RGB iOS icons', () async {
      final out = StringBuffer();
      final err = StringBuffer();
      final code = await runChangeLogoCli(
        ['--project', tempDir.path, '--image', 'logo.png'],
        out: out,
        err: err,
      );

      expect(code, 0);
      expect(err.toString(), isEmpty);

      final mdpi = img.decodePng(
        await File(
          p.join(
            tempDir.path,
            'android',
            'app',
            'src',
            'main',
            'res',
            'mipmap-mdpi',
            'ic_launcher.png',
          ),
        ).readAsBytes(),
      )!;
      expect(mdpi.width, 48);
      expect(mdpi.height, 48);

      final ios40 = img.decodePng(
        await File(
          p.join(
            tempDir.path,
            'ios',
            'Runner',
            'Assets.xcassets',
            'AppIcon.appiconset',
            'Icon-App-20x20@2x.png',
          ),
        ).readAsBytes(),
      )!;
      expect(ios40.width, 40);
      expect(ios40.height, 40);
      expect(ios40.numChannels, 3);
    });

    test('returns usage exit code 64 when image is missing', () async {
      final out = StringBuffer();
      final err = StringBuffer();
      final code = await runChangeLogoCli([], out: out, err: err);

      expect(code, 64);
      expect(err.toString(), contains('Missing required image path'));
    });
  });
}
