import 'dart:convert';
import 'dart:io';

import 'package:html_viewer/data/starter_catalog.dart';
import 'package:html_viewer/export/html_compiler.dart';

void main() {
  const compiler = HtmlCompiler();
  final when = DateTime.utc(2026, 9, 5);
  Directory('build').createSync(recursive: true);
  for (final spec in starterCatalog(now: when)) {
    final uris = <String, String>{};
    for (final entry in spec.assets.entries) {
      final file = File(entry.value);
      if (!file.existsSync()) continue;
      final bytes = file.readAsBytesSync();
      final name = entry.key.toLowerCase();
      final mime = name.endsWith('.png')
          ? 'image/png'
          : name.endsWith('.gif')
          ? 'image/gif'
          : 'image/jpeg';
      uris[entry.key] = 'data:$mime;base64,${base64Encode(bytes)}';
    }
    final html = compiler.compile(spec.project, dataUris: uris);
    final out = File('build/${spec.project.id}.html');
    out.writeAsStringSync(html);
    stdout.writeln('wrote ${out.path} (${html.length} bytes)');
  }
}
