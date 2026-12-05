import 'dart:io';

import 'package:args/args.dart';

import 'logo_changer.dart';
import 'name_changer.dart';

const int _exOk = 0;
const int _exUsage = 64;
const int _exSoftware = 70;

/// Runs the `change_name` CLI command and returns a POSIX exit code.
Future<int> runChangeNameCli(
  List<String> args, {
  StringSink? out,
  StringSink? err,
}) async {
  final stdoutSink = out ?? stdout;
  final stderrSink = err ?? stderr;

  final parser = ArgParser()
    ..addOption(
      'name',
      abbr: 'n',
      help: 'New display name for the application.',
    )
    ..addOption(
      'project',
      abbr: 'p',
      help: 'Path to the Flutter project root (defaults to current directory).',
    )
    ..addFlag(
      'help',
      abbr: 'h',
      negatable: false,
      help: 'Print usage information.',
    );

  final ArgResults results;
  try {
    results = parser.parse(args);
  } on FormatException catch (e) {
    stderrSink
      ..writeln(e.message)
      ..writeln()
      ..writeln('Usage: dart run type_changer:change_name [options] <name>')
      ..writeln(parser.usage);
    return _exUsage;
  }

  if (results.flag('help')) {
    stdoutSink
      ..writeln('Change the app name for Android, iOS, and Flutter.')
      ..writeln()
      ..writeln('Usage: dart run type_changer:change_name [options] <name>')
      ..writeln(parser.usage);
    return _exOk;
  }

  final nameArg = results.option('name') ??
      (results.rest.isNotEmpty ? results.rest.join(' ') : null);
  if (nameArg == null || nameArg.trim().isEmpty) {
    stderrSink
      ..writeln('Error: Missing required app name.')
      ..writeln()
      ..writeln('Usage: dart run type_changer:change_name [options] <name>')
      ..writeln(parser.usage);
    return _exUsage;
  }

  try {
    final changer = NameChanger(projectRoot: results.option('project'));
    final updated = await changer.changeName(nameArg);
    stdoutSink.writeln('Updated app name to "${nameArg.trim()}" in:');
    for (final file in updated) {
      stdoutSink.writeln('  - $file');
    }
    return _exOk;
  } on Object catch (e) {
    stderrSink.writeln('Error: $e');
    return _exSoftware;
  }
}

/// Runs the `change_logo` CLI command and returns a POSIX exit code.
Future<int> runChangeLogoCli(
  List<String> args, {
  StringSink? out,
  StringSink? err,
}) async {
  final stdoutSink = out ?? stdout;
  final stderrSink = err ?? stderr;

  final parser = ArgParser()
    ..addOption(
      'image',
      abbr: 'i',
      help: 'Path to the source logo image (e.g. assets/images/logo.png).',
    )
    ..addOption(
      'project',
      abbr: 'p',
      help: 'Path to the Flutter project root (defaults to current directory).',
    )
    ..addFlag(
      'help',
      abbr: 'h',
      negatable: false,
      help: 'Print usage information.',
    );

  final ArgResults results;
  try {
    results = parser.parse(args);
  } on FormatException catch (e) {
    stderrSink
      ..writeln(e.message)
      ..writeln()
      ..writeln('Usage: dart run type_changer:change_logo [options] <image_path>')
      ..writeln(parser.usage);
    return _exUsage;
  }

  if (results.flag('help')) {
    stdoutSink
      ..writeln('Generate Android and iOS launcher icons from a logo image.')
      ..writeln()
      ..writeln('Usage: dart run type_changer:change_logo [options] <image_path>')
      ..writeln(parser.usage);
    return _exOk;
  }

  final imageArg = results.option('image') ??
      (results.rest.isNotEmpty ? results.rest.first : null);
  if (imageArg == null || imageArg.trim().isEmpty) {
    stderrSink
      ..writeln('Error: Missing required image path.')
      ..writeln()
      ..writeln('Usage: dart run type_changer:change_logo [options] <image_path>')
      ..writeln(parser.usage);
    return _exUsage;
  }

  try {
    final changer = LogoChanger(projectRoot: results.option('project'));
    final generated = await changer.changeLogo(imageArg.trim());
    stdoutSink.writeln(
      'Generated ${generated.length} launcher icon(s) from "${imageArg.trim()}".',
    );
    return _exOk;
  } on Object catch (e) {
    stderrSink.writeln('Error: $e');
    return _exSoftware;
  }
}
