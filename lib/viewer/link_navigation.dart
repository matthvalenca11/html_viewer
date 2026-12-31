import 'package:flutter_inappwebview/flutter_inappwebview.dart';

bool isAppLink(Uri uri) {
  const schemes = {'mailto', 'tel', 'sms', 'facetime'};
  return schemes.contains(uri.scheme.toLowerCase());
}

bool isWebLink(Uri uri) {
  final scheme = uri.scheme.toLowerCase();
  return scheme == 'http' || scheme == 'https';
}

Future<void> openSystemUrl(Uri uri) async {
  try {
    await InAppBrowser.openWithSystemBrowser(url: WebUri.uri(uri));
  } catch (_) {}
}

Future<NavigationActionPolicy> decideExternalNavigation(
  NavigationAction action, {
  required bool openWebExternally,
}) async {
  final uri = action.request.url;
  if (uri == null) return NavigationActionPolicy.ALLOW;
  if (isAppLink(uri) || (openWebExternally && isWebLink(uri))) {
    await openSystemUrl(uri);
    return NavigationActionPolicy.CANCEL;
  }
  return NavigationActionPolicy.ALLOW;
}

Future<bool> handleCreateWindow(
  InAppWebViewController controller,
  CreateWindowAction action, {
  required bool openWebExternally,
}) async {
  final uri = action.request.url;
  if (uri == null) return false;
  if (isAppLink(uri) || openWebExternally || isWebLink(uri)) {
    await openSystemUrl(uri);
  }
  return false;
}

void registerOpenLinkHandler(InAppWebViewController controller) {
  controller.addJavaScriptHandler(
    handlerName: 'openLink',
    callback: (args) async {
      if (args.isEmpty) return null;
      final parsed = Uri.tryParse('${args.first}'.trim());
      if (parsed == null || !parsed.hasScheme) return null;
      if (isAppLink(parsed) || isWebLink(parsed)) {
        await openSystemUrl(parsed);
      }
      return null;
    },
  );
}
