import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import '../data/media_service.dart';
import '../data/project_store.dart';
import '../export/html_compiler.dart';
import '../models/project.dart';

class EditorController extends ChangeNotifier {
  EditorController({
    required this.store,
    required this.media,
    required Project project,
  }) : _project = project;

  final ProjectStore store;
  final MediaService media;
  final HtmlCompiler compiler = const HtmlCompiler();

  Project _project;
  String? selectedSectionId;
  Timer? _saveDebounce;
  Timer? _historyDebounce;
  final List<Project> _undoStack = [];
  final List<Project> _redoStack = [];
  bool _historyOpen = false;
  bool saving = false;
  DateTime? lastSavedAt;
  String? saveError;
  String? lastExportPath;
  String? lastWarning;

  Project get project => _project;

  PageSection? get selected {
    final id = selectedSectionId;
    if (id == null) return null;
    for (final s in _project.sections) {
      if (s.id == id) return s;
    }
    return null;
  }

  void select(String? id) {
    if (selectedSectionId == id) return;
    selectedSectionId = id;
    notifyListeners();
  }

  bool get canUndo => _undoStack.isNotEmpty;
  bool get canRedo => _redoStack.isNotEmpty;

  void _commit(Project next, {bool checkpoint = false}) {
    if (checkpoint || !_historyOpen) {
      _undoStack.add(_project);
      if (_undoStack.length > 40) _undoStack.removeAt(0);
      _redoStack.clear();
    }
    _historyOpen = true;
    _historyDebounce?.cancel();
    _historyDebounce = Timer(const Duration(milliseconds: 700), () {
      _historyOpen = false;
    });
    _project = next.touched();
    notifyListeners();
    _saveDebounce?.cancel();
    _saveDebounce = Timer(const Duration(milliseconds: 500), save);
  }

  void undo() {
    if (!canUndo) return;
    _redoStack.add(_project);
    _project = _undoStack.removeLast().touched();
    _repairSelection();
    _historyOpen = false;
    _saveDebounce?.cancel();
    _saveDebounce = Timer(const Duration(milliseconds: 300), save);
    notifyListeners();
  }

  void redo() {
    if (!canRedo) return;
    _undoStack.add(_project);
    _project = _redoStack.removeLast().touched();
    _repairSelection();
    _historyOpen = false;
    _saveDebounce?.cancel();
    _saveDebounce = Timer(const Duration(milliseconds: 300), save);
    notifyListeners();
  }

  void _repairSelection() {
    final id = selectedSectionId;
    final exists = id != null && _project.sections.any((s) => s.id == id);
    if (!exists) {
      selectedSectionId = _project.sections.isEmpty
          ? null
          : _project.sections.first.id;
    }
  }

  Future<void> save() async {
    saving = true;
    saveError = null;
    notifyListeners();
    try {
      await store.save(_project);
      lastSavedAt = DateTime.now();
    } catch (_) {
      saveError = 'Não foi possível salvar';
    } finally {
      saving = false;
      notifyListeners();
    }
  }

  void setTitle(String title) {
    _commit(_project.copyWith(title: title));
  }

  void setTheme(PageTheme theme) {
    _commit(_project.copyWith(theme: theme));
  }

  void updateSection(PageSection section, {bool checkpoint = false}) {
    final sections = _project.sections
        .map((s) => s.id == section.id ? section : s)
        .toList();
    _commit(_project.copyWith(sections: sections), checkpoint: checkpoint);
  }

  void addSection(SectionType type, {int? index}) {
    final section = PageSection(id: Project.newId(), type: type);
    final sections = [..._project.sections];
    final i = index ?? sections.length;
    sections.insert(i.clamp(0, sections.length), section);
    selectedSectionId = section.id;
    _commit(_project.copyWith(sections: sections), checkpoint: true);
  }

  void removeSection(String id) {
    final sections = _project.sections.where((s) => s.id != id).toList();
    if (selectedSectionId == id) {
      selectedSectionId = sections.isEmpty ? null : sections.first.id;
    }
    _commit(_project.copyWith(sections: sections), checkpoint: true);
  }

  void reorder(int oldIndex, int newIndex) {
    final sections = [..._project.sections];
    if (newIndex > oldIndex) newIndex -= 1;
    final item = sections.removeAt(oldIndex);
    sections.insert(newIndex, item);
    _commit(_project.copyWith(sections: sections), checkpoint: true);
  }

  Future<String?> pickAndStoreMedia({bool fromFiles = false}) async {
    final picked = fromFiles
        ? await media.pickFromFiles()
        : await media.pickFromGallery();
    if (picked == null) return null;
    await media.saveToProject(_project.id, picked);
    final assets = Map<String, MediaAsset>.from(_project.media)
      ..[picked.id] = picked.asset;
    _commit(_project.copyWith(media: assets));
    lastWarning = picked.tooLarge
        ? 'Esta mídia tem mais de 4 MB. O HTML final pode ficar pesado.'
        : null;
    notifyListeners();
    return picked.id;
  }

  MediaAsset? mediaAsset(String id) => _project.media[id];

  int get estimatedExportBytes {
    final mediaBytes = _project.media.values.fold<int>(
      0,
      (sum, item) => sum + item.byteLength,
    );
    return (mediaBytes * 1.37).round() + 140 * 1024;
  }

  Future<File?> mediaFile(String id) => store.mediaFile(_project.id, id);

  void updateMediaAsset(MediaAsset asset) {
    final assets = Map<String, MediaAsset>.from(_project.media)
      ..[asset.id] = asset;
    _commit(_project.copyWith(media: assets));
  }

  void duplicateSection(String id) {
    final index = _project.sections.indexWhere((s) => s.id == id);
    if (index < 0) return;
    final source = _project.sections[index];
    final copy = PageSection(
      id: Project.newId(),
      type: source.type,
      props: Map<String, dynamic>.from(source.props),
    );
    final sections = [..._project.sections]..insert(index + 1, copy);
    selectedSectionId = copy.id;
    _commit(_project.copyWith(sections: sections), checkpoint: true);
  }

  Future<String> compileToTemp({required bool editorMode}) {
    return _writeViewHtml(
      editorMode: editorMode,
      filename: '.folio-preview.html',
    );
  }

  Future<String> compileForPresentation() {
    return _writeViewHtml(editorMode: false, filename: '.folio-present.html');
  }

  Future<String> _writeViewHtml({
    required bool editorMode,
    required String filename,
  }) async {
    final srcs = await media.fileSrcsFor(_project);
    final html = compiler.compile(
      _project,
      dataUris: srcs,
      editorMode: editorMode,
    );
    final dir = await store.projectDir(_project.id);
    final file = File(p.join(dir.path, filename));
    await file.writeAsString(html);
    return file.path;
  }

  Future<String> exportHtml() async {
    final uris = await media.dataUrisFor(_project);
    final html = compiler.compile(_project, dataUris: uris);
    final bytes = html.length;
    lastWarning = bytes > 6 * 1024 * 1024
        ? 'O arquivo passou de 6 MB. Considere comprimir imagens ou trocar GIFs.'
        : lastWarning;
    final dir = await store.projectDir(_project.id);
    final safe = _project.title
        .replaceAll(RegExp(r'[^\w\s-]'), '')
        .trim()
        .replaceAll(RegExp(r'\s+'), '_');
    final name = (safe.isEmpty ? 'pagina' : safe).toLowerCase();
    final file = File(p.join(dir.path, '$name.html'));
    await file.writeAsString(html);
    lastExportPath = file.path;
    notifyListeners();
    return file.path;
  }

  @override
  void dispose() {
    _saveDebounce?.cancel();
    _historyDebounce?.cancel();
    super.dispose();
  }
}
