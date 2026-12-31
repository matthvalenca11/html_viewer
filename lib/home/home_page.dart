import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../data/project_store.dart';
import '../data/page_recipes.dart';
import '../data/media_service.dart';
import '../data/starter_seeder.dart';
import '../editor/editor_page.dart';
import '../local_html_path.dart';
import '../models/project.dart';
import '../viewer/fullscreen_viewer.dart';

enum _StartMedia { none, logo, image }

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.store});

  final ProjectStore store;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _urlController = TextEditingController();
  List<ProjectSummary> _items = const [];
  bool _busy = false;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    try {
      await seedStarterProjects(widget.store);
      final items = await widget.store.listSummaries();
      if (!mounted) return;
      setState(() {
        _items = items;
        _loaded = true;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loaded = true);
    }
  }

  void _toast(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _newPage() async {
    final recipe = await showModalBottomSheet<PageRecipe>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Que página você quer criar?',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'A estrutura vem pronta e continua totalmente editável.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: MediaQuery.sizeOf(context).width > 620 ? 4 : 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.35,
                children: [
                  for (final item in PageRecipe.values)
                    InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => Navigator.pop(context, item),
                      child: Ink(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.white12),
                        ),
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.mark,
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                            const Spacer(),
                            Text(
                              item.label,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              item.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (recipe == null || !mounted) return;
    var project = projectFromRecipe(recipe);
    final start = await showModalBottomSheet<_StartMedia>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Defina o visual inicial',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'Uma marca ou foto já cria uma paleta coerente automaticamente.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  for (final item in const [
                    (_StartMedia.none, 'Sem mídia', Icons.arrow_forward),
                    (_StartMedia.logo, 'Logo', Icons.diamond_outlined),
                    (_StartMedia.image, 'Foto', Icons.image_outlined),
                  ])
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pop(context, item.$1),
                          icon: Icon(item.$3),
                          label: Text(item.$2),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted) return;
    if (start != null && start != _StartMedia.none) {
      final service = MediaService(widget.store);
      final picked = start == _StartMedia.logo
          ? await service.pickFromFiles()
          : await service.pickFromGallery();
      if (picked != null) {
        await service.saveToProject(project.id, picked);
        final first = project.sections.first;
        final hero = start == _StartMedia.logo
            ? first
                  .withProp('variant', 'brand')
                  .withProp('frame', 'logo')
                  .withProp('fit', 'contain')
            : first
                  .withProp('variant', 'photo')
                  .withProp('mediaId', picked.id)
                  .withProp('frame', 'photo')
                  .withProp('fit', 'cover');
        project = project.copyWith(
          theme: project.theme
              .copyWith(
                logoMediaId: start == _StartMedia.logo ? picked.id : null,
              )
              .harmonizedWith(picked.asset, PaletteHarmony.analogous),
          sections: [hero, ...project.sections.skip(1)],
          media: {picked.id: picked.asset},
        );
      }
    }
    await widget.store.save(project);
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EditorPage(project: project, store: widget.store),
      ),
    );
    await _reload();
  }

  Future<void> _openProject(ProjectSummary summary) async {
    final project = await widget.store.load(summary.id);
    if (!mounted) return;
    if (project == null) {
      _toast('Não foi possível abrir esta página.');
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EditorPage(project: project, store: widget.store),
      ),
    );
    await _reload();
  }

  Future<void> _delete(ProjectSummary summary) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Apagar página?'),
        content: Text('“${summary.title}” será removida deste aparelho.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Apagar'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await widget.store.delete(summary.id);
    await _reload();
  }

  WebUri? _parseUserUrl(String raw) {
    var s = raw.trim();
    if (s.isEmpty) return null;
    if (!s.contains('://')) s = 'https://$s';
    final uri = Uri.tryParse(s);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) return null;
    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') return null;
    return WebUri(uri.toString());
  }

  void _openUrl() {
    if (kIsWeb) {
      _toast('Disponível apenas em iOS, iPadOS e Android.');
      return;
    }
    final webUri = _parseUserUrl(_urlController.text);
    if (webUri == null) {
      _toast('Digite um endereço válido (ex.: exemplo.com ou https://…).');
      return;
    }
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => FullScreenWebViewerPage.url(webUri),
      ),
    );
  }

  Future<void> _pickAndOpen() async {
    if (kIsWeb) {
      _toast('Disponível apenas em iOS, iPadOS e Android.');
      return;
    }
    setState(() => _busy = true);
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['html', 'htm'],
        allowMultiple: false,
        withReadStream: true,
      );
      if (!mounted) return;
      if (result == null || result.files.isEmpty) return;
      final picked = result.files.single;
      if (!isHtmlFileName(picked.name)) {
        _toast('Selecione um arquivo .html ou .htm.');
        return;
      }
      final path = await resolveLocalHtmlPath(picked);
      if (!mounted) return;
      if (path == null) {
        _toast('Não foi possível acessar o arquivo.');
        return;
      }
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (context) => FullScreenWebViewerPage.file(path),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 840;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: _busy
            ? const Center(child: CircularProgressIndicator())
            : CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      wide ? 40 : 22,
                      32,
                      wide ? 40 : 22,
                      8,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FOLIO',
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(
                                  letterSpacing: 3.2,
                                  fontWeight: FontWeight.w500,
                                  color: scheme.secondary,
                                ),
                          ),
                          const SizedBox(height: 22),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              FilledButton.icon(
                                onPressed: _newPage,
                                icon: const Icon(Icons.add),
                                label: const Text('Nova página'),
                              ),
                              FilledButton.tonal(
                                onPressed: _pickAndOpen,
                                child: const Text('Abrir HTML'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _urlController,
                                  keyboardType: TextInputType.url,
                                  autocorrect: false,
                                  textInputAction: TextInputAction.go,
                                  onSubmitted: (_) => _openUrl(),
                                  decoration: const InputDecoration(
                                    hintText: 'exemplo.com',
                                    labelText: 'URL',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              FilledButton.tonal(
                                onPressed: _openUrl,
                                child: const Text('Ir'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 36),
                          Text(
                            'Suas páginas',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (!_loaded)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    )
                  else if (_items.isEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
                        child: Text(
                          '—',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: scheme.onSurface.withValues(alpha: 0.6),
                              ),
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        wide ? 32 : 16,
                        8,
                        wide ? 32 : 16,
                        40,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: wide ? 2 : 1,
                          mainAxisExtent: 108,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        delegate: SliverChildBuilderDelegate((context, i) {
                          final item = _items[i];
                          final color = _colorFromHex(item.preset.swatch);
                          return Material(
                            color: Theme.of(context).cardTheme.color,
                            shape: Theme.of(context).cardTheme.shape,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(18),
                              onTap: () => _openProject(item),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  14,
                                  8,
                                  14,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 8,
                                      height: double.infinity,
                                      decoration: BoxDecoration(
                                        color: color,
                                        borderRadius: BorderRadius.circular(99),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            item.title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleMedium,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${item.preset.label} · ${item.sectionCount} seções · ${_fmt(item.updatedAt)}',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: () => _delete(item),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }, childCount: _items.length),
                      ),
                    ),
                ],
              ),
      ),
    );
  }

  Color _colorFromHex(String hex) {
    var h = hex.replaceAll('#', '');
    if (h.length == 6) h = 'FF$h';
    return Color(int.parse(h, radix: 16));
  }

  String _fmt(DateTime dt) {
    final l = dt.toLocal();
    final d = l.day.toString().padLeft(2, '0');
    final m = l.month.toString().padLeft(2, '0');
    return '$d/$m/${l.year}';
  }
}
