String escapeHtml(String raw) {
  return raw
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;')
      .replaceAll("'", '&#39;');
}

String escapeAttr(String raw) => escapeHtml(raw);

/// Só âncoras, http(s), mailto e tel.
String safeHref(String raw) {
  final t = raw.trim();
  if (t.isEmpty) return '#';
  if (t.startsWith('#')) {
    final id = t.substring(1).replaceAll(RegExp(r'[^A-Za-z0-9_\-]'), '');
    return id.isEmpty ? '#' : '#$id';
  }
  var candidate = t;
  if (!candidate.contains('://') &&
      !candidate.startsWith('mailto:') &&
      !candidate.startsWith('tel:') &&
      RegExp(r'^[A-Za-z0-9.-]+\.[A-Za-z]{2,}').hasMatch(candidate)) {
    candidate = 'https://$candidate';
  }
  final uri = Uri.tryParse(candidate);
  if (uri == null || !uri.hasScheme) return '#';
  final scheme = uri.scheme.toLowerCase();
  if (scheme == 'http' ||
      scheme == 'https' ||
      scheme == 'mailto' ||
      scheme == 'tel') {
    return escapeAttr(uri.toString());
  }
  return '#';
}

String hrefAttrs(String raw) {
  final href = safeHref(raw);
  final web = href.startsWith('http://') || href.startsWith('https://');
  final extra = web ? ' target="_blank" rel="noopener noreferrer"' : '';
  return 'href="$href"$extra';
}

/// Texto com **negrito**, *itálico*, [links](#id) e quebras de linha.
String formatRich(String raw) {
  final out = StringBuffer();
  var rest = raw;
  final re = RegExp(r'\[(.+?)\]\((.+?)\)');
  while (true) {
    final m = re.firstMatch(rest);
    if (m == null) {
      out.write(_formatInline(rest));
      break;
    }
    out.write(_formatInline(rest.substring(0, m.start)));
    out.write(
      '<a class="ia-link" ${hrefAttrs(m[2]!)}>${_formatInline(m[1]!, autolink: false)}</a>',
    );
    rest = rest.substring(m.end);
  }
  return out.toString();
}

String _formatInline(String raw, {bool autolink = true}) {
  var e = escapeHtml(raw).replaceAll('\n', '<br>');
  e = e.replaceAllMapped(
    RegExp(r'\*\*(.+?)\*\*'),
    (m) => '<strong>${m[1]}</strong>',
  );
  e = e.replaceAllMapped(
    RegExp(r'(?<!\*)\*(?!\*)(.+?)(?<!\*)\*(?!\*)'),
    (m) => '<em>${m[1]}</em>',
  );
  return autolink ? _autolink(e) : e;
}

String _autolink(String raw) {
  final held = <String>[];
  var work = raw.replaceAllMapped(RegExp(r'</?(?:br|strong|em)[^>]*>'), (m) {
    held.add(m[0]!);
    return '\u0000${held.length - 1}\u0000';
  });

  String hold(String html) {
    held.add(html);
    return '\u0000${held.length - 1}\u0000';
  }

  work = work.replaceAllMapped(
    RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b'),
    (m) => hold('<a class="ia-link" ${hrefAttrs('mailto:${m[0]}')}>${m[0]}</a>'),
  );
  work = work.replaceAllMapped(
    RegExp(r'(?:https?://|www\.)[^\s<]+', caseSensitive: false),
    (m) {
      var visible = m[0]!;
      var trailing = '';
      final cut = RegExp(r'[),.;:!?]+$').firstMatch(visible);
      if (cut != null) {
        trailing = cut[0]!;
        visible = visible.substring(0, cut.start);
      }
      return '${hold('<a class="ia-link" ${hrefAttrs(visible)}>$visible</a>')}$trailing';
    },
  );
  work = work.replaceAllMapped(
    RegExp(r'(^|[\s>])@([A-Za-z0-9._]{2,30})\b'),
    (m) =>
        '${m[1]}${hold('<a class="ia-link" ${hrefAttrs('https://www.instagram.com/${m[2]}')}>@${m[2]}</a>')}',
  );

  return work.replaceAllMapped(
    RegExp(r'\u0000(\d+)\u0000'),
    (m) => held[int.parse(m[1]!)],
  );
}
