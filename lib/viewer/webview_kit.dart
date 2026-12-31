import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

Set<Factory<OneSequenceGestureRecognizer>> webViewScrollGestures() {
  return {Factory<EagerGestureRecognizer>(EagerGestureRecognizer.new)};
}

/// Largura lógica “desktop” para viewport (CSS / media queries), alinhada a ~iPad horizontal.
const int kDesktopViewportWidth = 1280;

/// User-Agent de desktop (Chrome/macOS) para páginas que decidem layout pelo UA.
const String kDesktopUserAgent =
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36';

/// Injeta/substitui meta viewport antes do layout, para não cair no modo “mobile estreito”.
final String kDesktopViewportUserScriptSource =
    '''
(function() {
  var w = '$kDesktopViewportWidth';
  var content = 'width=' + w + ', initial-scale=1, shrink-to-fit=no, maximum-scale=5, user-scalable=yes, viewport-fit=cover';
  function patch() {
    try {
      var m = document.querySelector('meta[name="viewport"]');
      if (m) {
        m.setAttribute('content', content);
      } else if (document.head) {
        m = document.createElement('meta');
        m.setAttribute('name', 'viewport');
        m.setAttribute('content', content);
        document.head.insertBefore(m, document.head.firstChild);
      }
    } catch (e) {}
  }
  patch();
  document.addEventListener('readystatechange', function() {
    if (document.readyState === 'interactive' || document.readyState === 'complete') patch();
  });
})();
''';

final UserScript kDesktopViewportUserScript = UserScript(
  source: kDesktopViewportUserScriptSource,
  injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
  groupName: 'desktop_viewport',
);

UserScript viewportUserScript(int width) {
  return UserScript(
    source:
        '''
(function() {
  var content = 'width=$width, initial-scale=1, shrink-to-fit=no, viewport-fit=cover';
  var meta = document.querySelector('meta[name="viewport"]');
  if (!meta && document.head) {
    meta = document.createElement('meta');
    meta.name = 'viewport';
    document.head.insertBefore(meta, document.head.firstChild);
  }
  if (meta) meta.setAttribute('content', content);
})();
''',
    injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
    groupName: 'folio_device_viewport',
  );
}

InAppWebViewSettings webViewSettingsForFile(
  String readAccessDir, {
  required bool usePhoneDesktopLayout,
}) {
  return InAppWebViewSettings(
    javaScriptEnabled: true,
    javaScriptCanOpenWindowsAutomatically: true,
    useShouldOverrideUrlLoading: true,
    supportMultipleWindows: true,
    domStorageEnabled: true,
    allowFileAccessFromFileURLs: true,
    allowUniversalAccessFromFileURLs: true,
    useOnDownloadStart: true,
    transparentBackground: false,
    allowFileAccess: true,
    allowContentAccess: true,
    hardwareAcceleration: true,
    disableVerticalScroll: false,
    disableHorizontalScroll: false,
    disallowOverScroll: false,
    allowsBackForwardNavigationGestures: false,
    allowingReadAccessTo: WebUri.uri(Uri.directory(readAccessDir)),
    userAgent: usePhoneDesktopLayout ? kDesktopUserAgent : '',
    useWideViewPort: usePhoneDesktopLayout,
    loadWithOverviewMode: false,
  );
}

InAppWebViewSettings webViewSettingsForRemote({
  required bool usePhoneDesktopLayout,
}) {
  return InAppWebViewSettings(
    javaScriptEnabled: true,
    javaScriptCanOpenWindowsAutomatically: true,
    useShouldOverrideUrlLoading: true,
    supportMultipleWindows: true,
    domStorageEnabled: true,
    useOnDownloadStart: true,
    transparentBackground: false,
    hardwareAcceleration: true,
    disableVerticalScroll: false,
    disableHorizontalScroll: false,
    disallowOverScroll: false,
    allowsBackForwardNavigationGestures: true,
    userAgent: usePhoneDesktopLayout ? kDesktopUserAgent : '',
    useWideViewPort: usePhoneDesktopLayout,
    loadWithOverviewMode: usePhoneDesktopLayout ? false : true,
  );
}
