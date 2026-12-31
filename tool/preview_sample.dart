import 'dart:io';

import 'package:html_viewer/export/html_compiler.dart';
import 'package:html_viewer/models/project.dart';

void main() {
  final project = Project.blank(preset: ThemePreset.porcelain);
  final html = const HtmlCompiler().compile(project, dataUris: const {});
  File('build/sample-porcelain.html')
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(html);
  stdout.writeln('wrote build/sample-porcelain.html');
}
