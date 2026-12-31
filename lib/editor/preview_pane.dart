import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:path/path.dart' as p;

import '../viewer/device_preset.dart';
import '../viewer/link_navigation.dart';
import '../viewer/webview_kit.dart';
import 'editor_controller.dart';

class PreviewPane extends StatefulWidget {
  const PreviewPane({
    super.key,
    required this.controller,
    this.onSectionSelected,
  });

  final EditorController controller;
  final VoidCallback? onSectionSelected;

  @override
  State<PreviewPane> createState() => _PreviewPaneState();
}

class _PreviewPaneState extends State<PreviewPane> {
  InAppWebViewController? _web;
  String? _path;
  String _signature = '';
  String? _selectedId;
  Timer? _reloadDebounce;
  bool _ready = false;
  PreviewDevice _device = PreviewDevice.responsive;

  EditorController get c => widget.controller;

  @override
  void initState() {
    super.initState();
    c.addListener(_onController);
    _rebuild(immediate: true);
  }

  @override
  void didUpdateWidget(covariant PreviewPane oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onController);
      widget.controller.addListener(_onController);
      _rebuild(immediate: true);
    }
  }

  @override
  void dispose() {
    _reloadDebounce?.cancel();
    c.removeListener(_onController);
    super.dispose();
  }

  void _onController() {
    final sig = _projectSignature();
    if (sig != _signature) {
      _rebuild();
    } else if (c.selectedSectionId != _selectedId) {
      _selectedId = c.selectedSectionId;
      _highlight(scroll: true);
    }
  }

  String _projectSignature() {
    return '${c.project.updatedAt.toIso8601String()}|${c.project.theme.preset.name}|${c.project.sections.length}';
  }

  Future<void> _rebuild({bool immediate = false}) async {
    _reloadDebounce?.cancel();
    if (immediate) {
      await _writeAndLoad();
      return;
    }
    _reloadDebounce = Timer(const Duration(milliseconds: 280), _writeAndLoad);
  }

  Future<void> _writeAndLoad() async {
    if (!mounted) return;
    try {
      final path = await c.compileToTemp(editorMode: true);
      _path = path;
      _signature = _projectSignature();
      _selectedId = c.selectedSectionId;
      final web = _web;
      if (web != null) {
        num scrollY = 0;
        try {
          final raw = await web.evaluateJavascript(
            source: '(window.scrollY || 0)',
          );
          scrollY = (raw is num) ? raw : num.tryParse('$raw') ?? 0;
        } catch (_) {}
        await web.loadUrl(
          urlRequest: URLRequest(url: WebUri.uri(Uri.file(path))),
        );
        await Future<void>.delayed(const Duration(milliseconds: 80));
        await web.evaluateJavascript(source: 'window.scrollTo(0, $scrollY);');
        await _highlight();
      } else if (mounted) {
        setState(() => _ready = true);
      }
    } catch (_) {
      if (mounted) setState(() => _ready = true);
    }
  }

  Future<void> _highlight({bool scroll = false}) async {
    final id = c.selectedSectionId;
    if (id == null || _web == null) return;
    try {
      await _web!.evaluateJavascript(
        source:
            "window.iaHighlight && iaHighlight('$id', ${scroll ? 'true' : 'false'});",
      );
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready && _path == null) {
      return const ColoredBox(
        color: Colors.black,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    final path = _path;
    if (path == null) {
      return const ColoredBox(
        color: Colors.black,
        child: Center(child: Text('Não foi possível gerar o preview.')),
      );
    }
    final viewport = _device.viewport;
    final scripts = viewport == null
        ? null
        : UnmodifiableListView<UserScript>([
            viewportUserScript(viewport.width.round()),
          ]);
    Widget webView() => InAppWebView(
      key: ValueKey('${_device.name}-$path'),
      initialSettings: webViewSettingsForFile(
        p.dirname(path),
        usePhoneDesktopLayout: false,
      ),
      initialUserScripts: scripts,
      gestureRecognizers: webViewScrollGestures(),
      initialUrlRequest: URLRequest(url: WebUri.uri(Uri.file(path))),
      onWebViewCreated: (controller) {
        _web = controller;
        registerOpenLinkHandler(controller);
        controller.addJavaScriptHandler(
          handlerName: 'sectionSelected',
          callback: (args) {
            if (args.isEmpty) return null;
            final id = '${args.first}';
            final changed = c.selectedSectionId != id;
            _selectedId = id;
            c.select(id);
            if (changed) widget.onSectionSelected?.call();
            return null;
          },
        );
      },
      shouldOverrideUrlLoading: (controller, action) {
        return decideExternalNavigation(action, openWebExternally: true);
      },
      onCreateWindow: (controller, action) {
        return handleCreateWindow(
          controller,
          action,
          openWebExternally: true,
        );
      },
      onLoadStop: (controller, url) {
        _highlight();
      },
    );

    final stage = viewport == null
        ? SizedBox.expand(child: webView())
        : Center(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: FittedBox(
                fit: BoxFit.contain,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: Colors.white24, width: 6),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black54,
                        blurRadius: 30,
                        offset: Offset(0, 16),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: SizedBox(
                      width: viewport.width,
                      height: viewport.height,
                      child: webView(),
                    ),
                  ),
                ),
              ),
            ),
          );

    return ColoredBox(
      color: const Color(0xFF090909),
      child: Column(
        children: [
          SizedBox(
            height: 46,
            child: Row(
              children: [
                const SizedBox(width: 12),
                Icon(_device.icon, size: 18),
                const SizedBox(width: 8),
                DropdownButtonHideUnderline(
                  child: DropdownButton<PreviewDevice>(
                    value: _device,
                    items: [
                      for (final device in PreviewDevice.values)
                        DropdownMenuItem(
                          value: device,
                          child: Text(device.label),
                        ),
                    ],
                    onChanged: (device) {
                      if (device == null) return;
                      _web = null;
                      setState(() => _device = device);
                    },
                  ),
                ),
                const Spacer(),
                Text(
                  _device.dimensions,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(width: 12),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(child: stage),
        ],
      ),
    );
  }
}
