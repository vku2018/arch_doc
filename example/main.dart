import 'dart:io';

import 'package:arch_doc/arch_doc.dart';

Future<void> main() async {
  final result = await ArchDocRunner().run(
    ArchDocOptions(
      command: ArchDocCommand.validate,
      rootPath: Directory('example').absolute.path,
    ),
  );

  stdout.writeln(
    result.success ? 'Architecture is valid.' : 'Architecture has findings.',
  );

  final evaluation = result.evaluation;
  if (evaluation != null) {
    stdout.writeln('Findings: ${evaluation.findings.length}');
    stdout.writeln('Validation summary: ${evaluation.validationSummary}');
  }

  for (final line in result.stdout) {
    stdout.writeln(line);
  }
}
