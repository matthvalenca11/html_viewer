import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/project.dart';

class ProjectStore {
  Directory? _root;

  Future<Directory> root() async {
    if (_root != null) return _root!;
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, 'projects'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    _root = dir;
    return dir;
  }

  Future<Directory> projectDir(String id) async {
    final dir = Directory(p.join((await root()).path, id));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<Directory> mediaDir(String projectId) async {
    final dir = Directory(p.join((await projectDir(projectId)).path, 'media'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  File _jsonFile(Directory dir) => File(p.join(dir.path, 'project.json'));

  Future<List<ProjectSummary>> listSummaries() async {
    final base = await root();
    final out = <ProjectSummary>[];
    await for (final entity in base.list()) {
      if (entity is! Directory) continue;
      final file = _jsonFile(entity);
      if (!await file.exists()) continue;
      try {
        final project = Project.fromJson(
          jsonDecode(await file.readAsString()) as Map<String, dynamic>,
        );
        out.add(
          ProjectSummary(
            id: project.id,
            title: project.title,
            updatedAt: project.updatedAt,
            preset: project.theme.preset,
            sectionCount: project.sections.length,
          ),
        );
      } catch (_) {
        // Arquivo corrompido: ignora na lista.
      }
    }
    out.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return out;
  }

  Future<Project?> load(String id) async {
    final file = _jsonFile(await projectDir(id));
    if (!await file.exists()) return null;
    return Project.fromJson(
      jsonDecode(await file.readAsString()) as Map<String, dynamic>,
    );
  }

  Future<void> save(Project project) async {
    final dir = await projectDir(project.id);
    await _jsonFile(dir).writeAsString(
      const JsonEncoder.withIndent('  ').convert(project.toJson()),
    );
  }

  Future<void> delete(String id) async {
    final dir = Directory(p.join((await root()).path, id));
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
  }

  Future<File?> mediaFile(String projectId, String mediaId) async {
    final file = File(p.join((await mediaDir(projectId)).path, mediaId));
    if (await file.exists()) return file;
    return null;
  }

  Future<String> writeMedia({
    required String projectId,
    required String mediaId,
    required List<int> bytes,
  }) async {
    final file = File(p.join((await mediaDir(projectId)).path, mediaId));
    await file.writeAsBytes(bytes, flush: true);
    return mediaId;
  }

  Future<void> deleteMedia(String projectId, String mediaId) async {
    final file = File(p.join((await mediaDir(projectId)).path, mediaId));
    if (await file.exists()) {
      await file.delete();
    }
  }
}
