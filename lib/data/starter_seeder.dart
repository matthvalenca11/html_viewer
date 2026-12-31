import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;

import '../models/project.dart';
import 'bitmap_convert.dart';
import 'project_store.dart';
import 'starter_catalog.dart';

const starterRevision = 40;

Future<void> seedStarterProjects(ProjectStore store) async {
  final mark = File(p.join((await store.root()).path, '.starters-rev'));
  final current = await mark.exists() ? (await mark.readAsString()).trim() : '';
  final refresh = current != '$starterRevision';

  for (final spec in starterCatalog()) {
    final existing = await store.load(spec.project.id);
    if (existing != null && !refresh) continue;
    final assets = <String, MediaAsset>{};
    for (final entry in spec.assets.entries) {
      try {
        final data = await rootBundle.load(entry.value);
        final bytes = data.buffer.asUint8List();
        await store.writeMedia(
          projectId: spec.project.id,
          mediaId: entry.key,
          bytes: bytes,
        );
        final analysis = rasterizeToBitmap(bytes).analysis;
        assets[entry.key] = MediaAsset(
          id: entry.key,
          width: analysis.width,
          height: analysis.height,
          byteLength: bytes.length,
          role: analysis.suggestedRole,
          palette: analysis.palette,
          luminance: analysis.luminance,
        );
      } catch (_) {
        // Asset ausente: a seção cai no placeholder.
      }
    }
    await store.save(spec.project.copyWith(media: assets));
  }
  await mark.writeAsString('$starterRevision');
}
