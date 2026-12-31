import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:path/path.dart' as p;

import 'device_preset.dart';
import 'link_navigation.dart';
import 'webview_kit.dart';

/// Visualização em tela inteira: arquivo local [file] ou página remota [url].
class FullScreenWebViewerPage extends StatefulWidget {
  const FullScreenWebViewerPage._({
    this.fileAbsolutePath,
    this.initialWebUri,
    this.device = PreviewDevice.responsive,
  }) : assert(
         (fileAbsolutePath != null) ^ (initialWebUri != null),
         'Informe arquivo ou URL.',
       ),
       super();

  factory FullScreenWebViewerPage.file(
    String fileAbsolutePath, {
    PreviewDevice device = PreviewDevice.responsive,
  }) {
    return FullScreenWebViewerPage._(
      fileAbsolutePath: fileAbsolutePath,
      device: device,
    );
  }

  factory FullScreenWebViewerPage.url(WebUri initialWebUri) {
    return FullScreenWebViewerPage._(initialWebUri: initialWebUri);
  }

  final String? fileAbsolutePath;
  final WebUri? initialWebUri;
  final PreviewDevice device;

  @override
  State<FullScreenWebViewerPage> createState() =>
      _FullScreenWebViewerPageState();
}

class _FullScreenWebViewerPageState extends State<FullScreenWebViewerPage> {
  InAppWebViewController? _controller;
  bool _backInProgress = false;
  bool _showGestureHint = true;
  bool _pageReady = false;
  Timer? _hintTimer;

  Future<void> _handleNavigateBack() async {
    if (!mounted || _backInProgress) return;
    _backInProgress = true;
    try {
      final c = _controller;
      if (c != null && await c.canGoBack()) {
        await c.goBack();
      } else if (mounted) {
        Navigator.of(context).pop();
      }
    } finally {
      _backInProgress = false;
    }
  }

  Widget _hintOverlay() {
    return Positioned(
      left: 20,
      right: 20,
      bottom: MediaQuery.paddingOf(context).bottom + 18,
      child: IgnorePointer(
        child: AnimatedOpacity(
          opacity: _showGestureHint ? 1 : 0,
          duration: const Duration(milliseconds: 450),
          child: Center(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.66),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: Colors.white24),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                child: Text(
                  'Deslize dois dedos para a direita para voltar',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _hintTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showGestureHint = false);
    });
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
    );
  }

  @override
  void dispose() {
    _hintTimer?.cancel();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.dispose();
  }

  Widget _buildWebView({
    required InAppWebViewSettings settings,
    required URLRequest initialRequest,
    UnmodifiableListView<UserScript>? userScripts,
  }) {
    return InAppWebView(
      initialSettings: settings,
      initialUserScripts: userScripts,
      initialUrlRequest: initialRequest,
      gestureRecognizers: webViewScrollGestures(),
      onWebViewCreated: (controller) {
        _controller = controller;
        registerOpenLinkHandler(controller);
        controller.addJavaScriptHandler(
          handlerName: 'goBack',
          callback: (args) {
            _handleNavigateBack();
            return null;
          },
        );
      },
      shouldOverrideUrlLoading: (controller, action) {
        return decideExternalNavigation(
          action,
          openWebExternally: widget.fileAbsolutePath != null,
        );
      },
      onCreateWindow: (controller, action) {
        return handleCreateWindow(
          controller,
          action,
          openWebExternally: widget.fileAbsolutePath != null,
        );
      },
      onLoadStop: (controller, url) {
        if (mounted && !_pageReady) setState(() => _pageReady = true);
      },
      onDownloadStartRequest: (_, __) async {},
      onReceivedError: (controller, request, error) {
        if (mounted && !_pageReady) setState(() => _pageReady = true);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewport = widget.device.viewport;
    final remoteDesktopOnPhone =
        widget.initialWebUri != null &&
        viewport == null &&
        MediaQuery.sizeOf(context).shortestSide < 600;
    final userScripts = viewport != null
        ? UnmodifiableListView<UserScript>([
            viewportUserScript(viewport.width.round()),
          ])
        : remoteDesktopOnPhone
        ? UnmodifiableListView<UserScript>([kDesktopViewportUserScript])
        : null;

    late final Widget webView;
    if (widget.initialWebUri != null) {
      webView = _buildWebView(
        settings: webViewSettingsForRemote(
          usePhoneDesktopLayout: remoteDesktopOnPhone,
        ),
        initialRequest: URLRequest(url: widget.initialWebUri!),
        userScripts: userScripts,
      );
    } else {
      final filePath = widget.fileAbsolutePath!;
      webView = _buildWebView(
        settings: webViewSettingsForFile(
          p.dirname(filePath),
          usePhoneDesktopLayout: false,
        ),
        initialRequest: URLRequest(url: WebUri.uri(Uri.file(filePath))),
        userScripts: userScripts,
      );
    }

    final body = viewport == null
        ? Stack(
            fit: StackFit.expand,
            children: [
              webView,
              if (!_pageReady)
                const IgnorePointer(
                  child: ColoredBox(
                    color: Color(0x88000000),
                    child: Center(
                      child: SizedBox(
                        width: 28,
                        height: 28,
                        child: CircularProgressIndicator(strokeWidth: 2.4),
                      ),
                    ),
                  ),
                ),
              _hintOverlay(),
            ],
          )
        : SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: 52,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: _handleNavigateBack,
                        icon: const Icon(Icons.close),
                      ),
                      const Spacer(),
                      Icon(widget.device.icon, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        '${widget.device.label} · ${widget.device.dimensions}',
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: FittedBox(
                        fit: BoxFit.contain,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: SizedBox(
                            width: viewport.width,
                            height: viewport.height,
                            child: webView,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _handleNavigateBack();
      },
      child: Scaffold(backgroundColor: Colors.black, body: body),
    );
  }
}
