import 'dart:io';
import 'dart:convert';
import '../utils_spinner.dart';

File? _resolveModelFile(List<String> args) {
  final firstArg = args[0].replaceAll('\\', '/');

  // Support passing a model directory or .dart file path directly.
  if (firstArg.contains('/') || firstArg.endsWith('.dart')) {
    final directFile = File(firstArg);
    if (firstArg.endsWith('.dart')) {
      return directFile.existsSync() ? directFile : null;
    }
    final dirName = firstArg.split('/').where((s) => s.isNotEmpty).last;
    final candidate = File('$firstArg/$dirName.dart');
    if (candidate.existsSync()) return candidate;
    final dir = Directory(firstArg);
    if (dir.existsSync()) {
      for (final entity in dir.listSync()) {
        if (entity is File &&
            entity.path.endsWith('.dart') &&
            !entity.path.endsWith('.g.dart') &&
            !entity.path.endsWith('.freezed.dart')) {
          return entity;
        }
      }
    }
    return null;
  }

  if (args.length < 2) return null;

  final className = args[0];
  final screenName = args[1];
  final modelFolderPath = 'lib/features/screens/$screenName/data/model';
  final fileName = className
      .replaceAllMapped(RegExp(r'(?<!^)([A-Z])'), (Match m) => '_${m.group(0)}')
      .toLowerCase();

  final directOutFile = File('$modelFolderPath/$fileName/$fileName.dart');
  if (directOutFile.existsSync()) {
    return directOutFile;
  }

  // Fallback: recursively search subdirectories under modelFolderPath.
  final modelDir = Directory(modelFolderPath);
  if (!modelDir.existsSync()) return null;

  final targetName = '$fileName.dart';
  for (final entity in modelDir.listSync(recursive: true, followLinks: false)) {
    if (entity is File) {
      final normalized = entity.path.replaceAll('\\', '/');
      if (normalized.endsWith('/$targetName')) {
        return File(normalized);
      }
    }
  }
  return null;
}

Future<void> runCommandBuild(List<String> args, Spinner spinner) async {
  if (args.isEmpty) {
    spinner.stop('Usage: dart run 2-run_commands_build.dart <ClassName> <ScreenName> | <ModelFolderOrFilePath>');
    exit(1);
  }

  final outFile = _resolveModelFile(args);
  if (outFile == null || !await outFile.exists()) {
    spinner.stop('Error: Model file for "${args.join(' ')}" does not exist! Please run 1-create_entity.dart first.');
    exit(1);
  }

  final normalizedPath = outFile.path.replaceAll('\\', '/');
  final relativePath = normalizedPath.replaceFirst(RegExp(r'\.dart$'), '');
//SubCatogeriesData
  if (args.contains('--no-build')) {
    spinner.stop('Model file created. Skipping build_runner as requested.');
    return;
  }

  stdout.write('Do you want to continue [Y/N]: ');
  final input = stdin.readLineSync(encoding: utf8)?.trim().toLowerCase() ?? '';

  if (input.isEmpty || input == 'n' || input == 'no') {
    spinner.stop('Aborted by user.');
    exit(0);
  }

  if (input == 'y' || input == 'yes') {

    stdout.write('Do you want generate only for this model [Y/N]: ');
    final input = stdin.readLineSync(encoding: utf8)?.trim().toLowerCase() ?? '';
    List<String>additionalArg=[];
    if ( input.toLowerCase() == 'y' || input.toLowerCase() == 'yes') {
      additionalArg=[
        '--build-filter=$relativePath.g.dart',
        '--build-filter=$relativePath.freezed.dart',

      ];
    }



    print('Running build_runner...');
    final process = await Process.start(
        'flutter',
        ['pub', 'run', 'build_runner', 'build','--delete-conflicting-outputs',...additionalArg],
        runInShell: true);
    process.stdout.transform(const SystemEncoding().decoder).listen(print);
    process.stderr.transform(const SystemEncoding().decoder).listen(print);

    await process.exitCode;

    spinner.stop();
  }else{
    // If user typed something else, treat as abort
    spinner.stop('Unrecognized input. Aborted.');
    exit(0);
  }
}

/// Allows running this script directly from the terminal for an existing class
/// Examples:
///   dart run lib/core/tools/model_creation/2-run_commands_build.dart RootClassName ScreenName
///   dart run lib/core/tools/model_creation/2-run_commands_build.dart lib/features/screens/employees/data/model/employees/get_all_employees_res
Future<void> main(List<String> args) async {
  final spinner = Spinner('⚙️ Running Build Runner...');
  spinner.start();
  
  if (args.isEmpty || (!args[0].contains('/') && !args[0].contains('\\') && !args[0].endsWith('.dart') && args.length < 2)) {
    spinner.stop('Usage: dart run 2-run_commands_build.dart <ClassName> <ScreenName> | <ModelFolderOrFilePath>');
    exit(1);
  }
  
  // We don't need to pass code here anymore, just args and spinner
  await runCommandBuild(args, spinner);
}
//dart run lib/core/tools/model_creation/2-run_commands_build.dart lib/features/screens/requests/data/model/get_pending_approval_leaves_res/get_pending_approval_leaves_res.dart
