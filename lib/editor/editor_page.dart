import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../data/media_service.dart';
import '../data/project_store.dart';
import '../models/project.dart';
import '../viewer/fullscreen_viewer.dart';
import '../viewer/device_preset.dart';
import 'editor_controller.dart';
import 'inspector.dart';
import 'preview_pane.dart';
import 'section_palette.dart';

class EditorPage extends StatefulWidget {
  const EditorPage({super.key, required this.project, required this.store});

  final Project project;
  final ProjectStore store;

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  late final EditorController controller;
  late final TextEditingController _title;

  @override
  void initState() {
    super.initState();
    controller = EditorController(
      store: widget.store,
      media: MediaService(widget.store),
      project: widget.project,
    );
    if (widget.project.sections.isNotEmpty) {
      controller.select(widget.project.sections.first.id);
    }
    _title = TextEditingController(text: widget.project.title);
    controller.addListener(_syncTitle);
  }

  void _syncTitle() {
    if (_title.text != controller.project.title) {
      _title.value = _title.value.copyWith(text: controller.project.title);
    }
    final warning = controller.lastWarning;
    if (warning != null && mounted) {
      controller.lastWarning = null;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(warning)));
    }
  }

  @override
  void dispose() {
    controller.removeListener(_syncTitle);
    controller.dispose();
    _title.dispose();
    super.dispose();
  }

  Future<void> _addSection() async {
    final type = await showSectionPalette(context);
    if (type == null) return;
    final selected = controller.selectedSectionId;
    final selectedIndex = controller.project.sections.indexWhere(
      (section) => section.id == selected,
    );
    controller.addSection(
      type,
      index: selectedIndex < 0 ? null : selectedIndex + 1,
    );
  }

  Future<void> _present() async {
    final device = await showModalBottomSheet<PreviewDevice>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          child: GridView.count(
            shrinkWrap: true,
            crossAxisCount: MediaQuery.sizeOf(context).width >= 700 ? 3 : 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.7,
            children: [
              for (final item in PreviewDevice.values)
                InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => Navigator.pop(context, item),
                  child: Ink(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white12),
                    ),
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(item.icon),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.label),
                            Text(
                              item.dimensions,
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    if (device == null || !mounted) return;
    await controller.save();
    if (!mounted) return;
    final path = await controller.compileForPresentation();
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FullScreenWebViewerPage.file(path, device: device),
      ),
    );
  }

  Future<void> _export() async {
    final estimate = controller.estimatedExportBytes;
    final estimateMb = estimate / (1024 * 1024);
    if (estimateMb > 8) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('${estimateMb.toStringAsFixed(1)} MB estimados'),
          content: const Text('O HTML pode ficar pesado em redes móveis.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Revisar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Exportar'),
            ),
          ],
        ),
      );
      if (proceed != true) return;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Orçamento · ${estimateMb.toStringAsFixed(1)} MB · '
            '${estimateMb <= 4 ? 'leve' : 'atenção em rede móvel'}',
          ),
          duration: const Duration(milliseconds: 1200),
        ),
      );
    }
    final path = await controller.exportHtml();
    if (!mounted) return;
    final size = await File(path).length();
    final mb = (size / (1024 * 1024)).toStringAsFixed(2);
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'HTML · $mb MB',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () async {
                    Navigator.pop(context);
                    await SharePlus.instance.share(
                      ShareParams(
                        files: [XFile(path, mimeType: 'text/html')],
                        subject: controller.project.title,
                      ),
                    );
                  },
                  icon: const Icon(Icons.ios_share),
                  label: const Text('Compartilhar'),
                ),
                const SizedBox(height: 8),
                FilledButton.tonalIcon(
                  onPressed: () async {
                    Navigator.pop(context);
                    final bytes = await File(path).readAsBytes();
                    final name = path.split('/').last;
                    await FilePicker.platform.saveFile(
                      dialogTitle: 'Salvar HTML',
                      fileName: name,
                      type: FileType.custom,
                      allowedExtensions: const ['html'],
                      bytes: bytes.isEmpty ? utf8.encode('') : bytes,
                    );
                  },
                  icon: const Icon(Icons.save_alt),
                  label: const Text('Salvar'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _openInspectorSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.82,
          child: InspectorPanel(controller: controller),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final landscape = size.width > size.height;
    final tablet = size.shortestSide >= 600;
    final wide = tablet && landscape && size.width >= 980;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: TextField(
              controller: _title,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Título da página',
              ),
              style: Theme.of(context).textTheme.titleMedium,
              onChanged: controller.setTitle,
            ),
            actions: [
              if (controller.saving)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Center(
                    child: SizedBox.square(
                      dimension: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                )
              else if (controller.saveError != null)
                Icon(
                  Icons.cloud_off_outlined,
                  size: 18,
                  color: Theme.of(context).colorScheme.error,
                )
              else if (controller.lastSavedAt != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.check, size: 16),
                      if (wide) ...[
                        const SizedBox(width: 4),
                        Text(
                          'Salvo',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ],
                  ),
                ),
              if (wide) ...[
                IconButton(
                  tooltip: 'Desfazer',
                  onPressed: controller.canUndo ? controller.undo : null,
                  icon: const Icon(Icons.undo),
                ),
                IconButton(
                  tooltip: 'Refazer',
                  onPressed: controller.canRedo ? controller.redo : null,
                  icon: const Icon(Icons.redo),
                ),
              ],
              if (!wide)
                IconButton(
                  tooltip: 'Editar',
                  onPressed: _openInspectorSheet,
                  icon: const Icon(Icons.tune),
                ),
              if (wide)
                IconButton(
                  tooltip: 'Seção',
                  onPressed: _addSection,
                  icon: const Icon(Icons.add),
                ),
              IconButton(
                tooltip: 'Apresentar',
                onPressed: _present,
                icon: const Icon(Icons.play_arrow),
              ),
              if (wide)
                IconButton(
                  tooltip: 'Exportar HTML',
                  onPressed: _export,
                  icon: const Icon(Icons.ios_share),
                )
              else
                PopupMenuButton<String>(
                  tooltip: 'Mais',
                  onSelected: (action) {
                    if (action == 'undo') controller.undo();
                    if (action == 'redo') controller.redo();
                    if (action == 'export') _export();
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'undo',
                      enabled: controller.canUndo,
                      child: const Text('Desfazer'),
                    ),
                    PopupMenuItem(
                      value: 'redo',
                      enabled: controller.canRedo,
                      child: const Text('Refazer'),
                    ),
                    const PopupMenuItem(
                      value: 'export',
                      child: Text('Exportar HTML'),
                    ),
                  ],
                ),
              const SizedBox(width: 8),
            ],
          ),
          body: wide
              ? _WideEditor(controller: controller, onAdd: _addSection)
              : _NarrowEditor(
                  controller: controller,
                  onAdd: _addSection,
                  onInspect: _openInspectorSheet,
                ),
        );
      },
    );
  }
}

class _WideEditor extends StatelessWidget {
  const _WideEditor({required this.controller, required this.onAdd});

  final EditorController controller;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 260,
          child: _SectionRail(controller: controller, onAdd: onAdd),
        ),
        const VerticalDivider(width: 1),
        Expanded(child: PreviewPane(controller: controller)),
        const VerticalDivider(width: 1),
        SizedBox(width: 370, child: InspectorPanel(controller: controller)),
      ],
    );
  }
}

class _NarrowEditor extends StatelessWidget {
  const _NarrowEditor({
    required this.controller,
    required this.onAdd,
    required this.onInspect,
  });

  final EditorController controller;
  final VoidCallback onAdd;
  final VoidCallback onInspect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PreviewPane(
            controller: controller,
            onSectionSelected: onInspect,
          ),
        ),
        SizedBox(
          height: 104,
          child: _SectionRail(
            controller: controller,
            horizontal: true,
            onAdd: onAdd,
          ),
        ),
      ],
    );
  }
}

class _SectionRail extends StatelessWidget {
  const _SectionRail({
    required this.controller,
    required this.onAdd,
    this.horizontal = false,
  });

  final EditorController controller;
  final VoidCallback onAdd;
  final bool horizontal;

  Future<void> _showSectionActions(
    BuildContext context,
    PageSection section,
    int index,
    int count,
  ) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.arrow_back),
              title: const Text('Mover para antes'),
              enabled: index > 0,
              onTap: () => Navigator.pop(context, 'before'),
            ),
            ListTile(
              leading: const Icon(Icons.arrow_forward),
              title: const Text('Mover para depois'),
              enabled: index < count - 1,
              onTap: () => Navigator.pop(context, 'after'),
            ),
            ListTile(
              leading: const Icon(Icons.copy_outlined),
              title: const Text('Duplicar'),
              onTap: () => Navigator.pop(context, 'duplicate'),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: const Text('Remover'),
              enabled: count > 1,
              onTap: () => Navigator.pop(context, 'remove'),
            ),
          ],
        ),
      ),
    );
    if (action == 'before') controller.reorder(index, index - 1);
    if (action == 'after') controller.reorder(index, index + 2);
    if (action == 'duplicate') controller.duplicateSection(section.id);
    if (action == 'remove') controller.removeSection(section.id);
  }

  @override
  Widget build(BuildContext context) {
    final sections = controller.project.sections;
    if (horizontal) {
      return ListView.separated(
        padding: const EdgeInsets.all(12),
        scrollDirection: Axis.horizontal,
        itemCount: sections.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          if (i == sections.length) {
            return SizedBox(
              width: 72,
              child: OutlinedButton(
                onPressed: onAdd,
                child: const Icon(Icons.add),
              ),
            );
          }
          final s = sections[i];
          final selected = s.id == controller.selectedSectionId;
          return SizedBox(
            width: 152,
            child: Material(
              color: selected
                  ? Theme.of(context).colorScheme.primaryContainer
                  : Theme.of(context).colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => controller.select(s.id),
                onLongPress: () =>
                    _showSectionActions(context, s, i, sections.length),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${i + 1} · ${s.type.label}',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _railSummary(s),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Estrutura',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: onAdd,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Seção'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ReorderableListView.builder(
            padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
            itemCount: sections.length,
            onReorder: controller.reorder,
            itemBuilder: (context, i) {
              final s = sections[i];
              final selected = s.id == controller.selectedSectionId;
              return Card(
                key: ValueKey(s.id),
                color: selected
                    ? Theme.of(context).colorScheme.primaryContainer
                    : null,
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: ListTile(
                  dense: true,
                  selected: selected,
                  leading: SizedBox(
                    width: 24,
                    child: Text(
                      '${i + 1}'.padLeft(2, '0'),
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                  title: Text(
                    _railSummary(s),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(s.type.label),
                  trailing: PopupMenuButton<String>(
                    tooltip: 'Ações',
                    onSelected: (action) {
                      if (action == 'duplicate') {
                        controller.duplicateSection(s.id);
                      } else if (action == 'remove' && sections.length > 1) {
                        controller.removeSection(s.id);
                      }
                    },
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                        value: 'duplicate',
                        child: Text('Duplicar'),
                      ),
                      PopupMenuItem(
                        value: 'remove',
                        enabled: sections.length > 1,
                        child: const Text('Remover'),
                      ),
                    ],
                  ),
                  onTap: () => controller.select(s.id),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

String _railSummary(PageSection section) {
  for (final key in const ['headline', 'text', 'quote', 'caption', 'kicker']) {
    final value = section.str(key).trim();
    if (value.isNotEmpty) return value;
  }
  return section.type.label;
}
