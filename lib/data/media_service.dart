import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../models/project.dart';
import 'bitmap_convert.dart';
import 'project_store.dart';

const _uuid = Uuid();

class PickedMedia {
  const PickedMedia({
    required this.id,
    required this.bytes,
    required this.mime,
    required this.tooLarge,
    required this.asset,
  });

  final String id;
  final List<int> bytes;
  final String mime;
  final bool tooLarge;
  final MediaAsset asset;
}

class MediaService {
  MediaService(this.store);

  final ProjectStore store;
  final ImagePicker _picker = ImagePicker();

  static const int warnBytes = 4 * 1024 * 1024;

  Future<PickedMedia?> pickFromGallery() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file == null) return null;
    return _fromBytes(await File(file.path).readAsBytes());
  }

  Future<PickedMedia?> pickFromFiles() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const [
        'jpg',
        'jpeg',
        'png',
        'gif',
        'webp',
        'heic',
        'heif',
        'bmp',
        'tif',
        'tiff',
      ],
      withData: true,
    );
    if (result == null || result.files.isEmpty) return null;
    final f = result.files.single;
    List<int>? bytes = f.bytes;
    if (bytes == null && f.path != null) {
      bytes = await File(f.path!).readAsBytes();
    }
    if (bytes == null) return null;
    return _fromBytes(bytes);
  }

  Future<PickedMedia> _fromBytes(List<int> bytes) async {
    final bitmap = rasterizeToBitmap(bytes);
    final id = '${_uuid.v4()}.${bitmap.ext}';
    final a = bitmap.analysis;
    return PickedMedia(
      id: id,
      bytes: bitmap.bytes,
      mime: bitmap.mime,
      tooLarge: bitmap.bytes.length > warnBytes,
      asset: MediaAsset(
        id: id,
        width: a.width,
        height: a.height,
        byteLength: bitmap.bytes.length,
        role: a.suggestedRole,
        palette: a.palette,
        luminance: a.luminance,
      ),
    );
  }

  Future<String> saveToProject(String projectId, PickedMedia media) {
    return store.writeMedia(
      projectId: projectId,
      mediaId: media.id,
      bytes: media.bytes,
    );
  }

  Set<String> mediaIdsFor(Project project) {
    final ids = <String>{};
    final logo = project.theme.logoMediaId;
    if (logo != null) ids.add(logo);
    for (final section in project.sections) {
      final media = section.str('mediaId');
      if (media.isNotEmpty) ids.add(media);
      final bridgeMedia = section.str('bridgeMediaId');
      if (bridgeMedia.isNotEmpty) ids.add(bridgeMedia);
      for (final item in section.items('items')) {
        final id = item['mediaId'] as String?;
        if (id != null && id.isNotEmpty) ids.add(id);
      }
    }
    return ids;
  }

  Future<Map<String, String>> dataUrisFor(Project project) async {
    final map = <String, String>{};
    for (final id in mediaIdsFor(project)) {
      final file = await store.mediaFile(project.id, id);
      if (file == null) continue;
      final bytes = await file.readAsBytes();
      final mime = _mimeFor(id);
      map[id] = 'data:$mime;base64,${base64Encode(bytes)}';
    }
    return map;
  }

  Future<Map<String, String>> fileSrcsFor(Project project) async {
    final map = <String, String>{};
    for (final id in mediaIdsFor(project)) {
      final file = await store.mediaFile(project.id, id);
      if (file == null) continue;
      map[id] = 'media/${Uri.encodeComponent(id)}';
    }
    return map;
  }

  static String _mimeFor(String name) {
    final lower = name.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.gif')) return 'image/gif';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }
}
