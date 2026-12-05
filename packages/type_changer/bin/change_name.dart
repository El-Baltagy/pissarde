import 'dart:io';

import 'package:type_changer/src/cli.dart';

Future<void> main(List<String> args) async {
  exitCode = await runChangeNameCli(args);
}
