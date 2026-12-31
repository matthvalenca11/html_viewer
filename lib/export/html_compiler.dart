import '../models/project.dart';
import 'html_escape.dart';
import 'runtime_css.dart';

class HtmlCompiler {
  const HtmlCompiler();

  String compile(
    Project project, {
    required Map<String, String> dataUris,
    bool editorMode = false,
  }) {
    final tokens = project.theme.tokens;
    final theme = project.theme;
    final motion = theme.motion.clamp(0.4, 1.4);
    final body = StringBuffer();
    for (final section in project.sections) {
      body.write(
        _section(
          section,
          dataUris: dataUris,
          logoMediaId: project.theme.logoMediaId,
        ),
      );
    }

    final title = escapeHtml(project.title);
    return '''<!doctype html>
<html lang="${escapeAttr(project.language)}">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover" />
  <title>$title</title>
  <style>
    ${runtimeCss(editorMode: editorMode)}
    :root {
      --bg: ${tokens.bg};
      --surface: ${tokens.surface};
      --text: ${tokens.text};
      --muted: ${tokens.muted};
      --accent: ${tokens.accent};
      --accent-2: ${theme.secondaryOverride ?? tokens.accent};
      --line: ${tokens.line};
      --hero-overlay: ${tokens.heroOverlay};
      --on-hero: ${tokens.onHero};
      --motion: $motion;
      --pad: ${theme.padCss};
      --display: ${theme.displayCss};
      --radius: ${theme.radiusCss};
      --max: ${theme.pageWidth.css};
      --font-display: ${theme.displayFont.css};
      --font-body: ${theme.bodyFont.css};
    }
  </style>
</head>
<body>
  <main class="ia-page ia-mood-${escapeAttr(theme.preset.name)} ia-type-${theme.typography.name} ia-scale-${theme.typeScale.name} ia-density-${theme.density.name} ia-bg-${theme.background.name} ia-motion-${theme.motionProfile.name}${theme.sectionFocus ? ' ia-focus-sections' : ''}">
    <div class="ia-scroll-progress" aria-hidden="true"></div>
    $body
  </main>
  <script>
    ${runtimeJs()}
  </script>
</body>
</html>
''';
  }

  String _media(
    String? mediaId,
    Map<String, String> dataUris, {
    String alt = '',
    double focalX = 0.5,
    double focalY = 0.5,
    double? focalMobileX,
    double? focalMobileY,
    bool eager = false,
  }) {
    final src = (mediaId != null && mediaId.isNotEmpty)
        ? dataUris[mediaId]
        : null;
    if (src == null) {
      return '<div class="ia-ph" role="img" aria-label="${escapeAttr(alt)}"></div>';
    }
    final x = (focalX.clamp(0, 1) * 100).toStringAsFixed(1);
    final y = (focalY.clamp(0, 1) * 100).toStringAsFixed(1);
    final mx = ((focalMobileX ?? focalX).clamp(0, 1) * 100).toStringAsFixed(1);
    final my = ((focalMobileY ?? focalY).clamp(0, 1) * 100).toStringAsFixed(1);
    final load = eager
        ? 'fetchpriority="high"'
        : 'loading="lazy"';
    return '<img src="$src" alt="${escapeAttr(alt)}" decoding="async" $load style="--focus-mobile-x:$mx%;--focus-mobile-y:$my%;object-position:$x% $y%" />';
  }

  String _section(
    PageSection section, {
    required Map<String, String> dataUris,
    String? logoMediaId,
  }) {
    final id = escapeAttr(section.id);
    final cls = [
      'ia-tone-${section.str('tone', 'base')}',
      'ia-align-${section.str('align', 'left')}',
      'ia-width-${section.str('width', 'regular')}',
      'ia-place-${section.str('place', 'end')}',
      'ia-fit-${section.str('fit', 'cover')}',
      'ia-v-${section.str('variant', 'default')}',
      'ia-media-${section.str('mediaMotion', 'still')}',
      'ia-transition-${section.str('transition', 'blend')}',
      'ia-height-${section.str('height', 'natural')}',
      if (section.str('bridge', 'none') != 'none') 'ia-has-bridge',
    ].join(' ');
    final inner = switch (section.type) {
      SectionType.cinematicHero => _hero(section, dataUris, logoMediaId),
      SectionType.statement => _statement(section),
      SectionType.mediaSplit => _split(section, dataUris),
      SectionType.stickyFeature => _sticky(section, dataUris),
      SectionType.gallery => _gallery(section, dataUris),
      SectionType.stats => _stats(section),
      SectionType.quote => _quote(section),
      SectionType.logoGrid => _logos(section, dataUris),
      SectionType.ctaClose => _cta(section),
      SectionType.fullBleed => _bleed(section, dataUris),
      SectionType.columns => _columns(section),
      SectionType.rule => _rule(section),
      SectionType.captionBand => _band(section, dataUris),
    };
    final bridge = _bridge(section, dataUris);
    return '<section id="$id" class="$cls" data-section-id="$id">$inner$bridge</section>';
  }

  String _bridge(PageSection section, Map<String, String> dataUris) {
    final type = section.str('bridge', 'none');
    if (type == 'none') return '';
    final side = escapeAttr(section.str('bridgeSide', 'center'));
    final label = section.str('bridgeLabel');
    final scale = section.numValue('bridgeScale', 1).clamp(0.6, 1.5);
    final mediaId = section.str('bridgeMediaId');
    final media = type == 'media' && mediaId.isNotEmpty
        ? _media(mediaId, dataUris, alt: label)
        : '';
    return '''
<div class="ia-bridge ia-bridge-${escapeAttr(type)} ia-bridge-$side" style="--bridge-scale:$scale" data-parallax="0.08" aria-hidden="${label.isEmpty}">
  <span class="ia-bridge-visual">$media</span>
  ${label.isEmpty ? '' : '<span class="ia-bridge-label">${escapeHtml(label)}</span>'}
</div>
''';
  }

  String _reveal(PageSection s, [String fallback = 'up']) {
    return escapeAttr(s.str('reveal', fallback));
  }

  String _frame(PageSection s, [String fallback = 'auto']) {
    return escapeAttr(s.str('frame', fallback));
  }

  String _kicker(String text) {
    if (text.trim().isEmpty) return '';
    return '<p class="ia-kicker">${escapeHtml(text)}</p>';
  }

  String _anchor(String label, String href, [String className = 'ia-link']) {
    if (label.trim().isEmpty) return '';
    return '<a class="$className" ${hrefAttrs(href)}>${escapeHtml(label.trim())}</a>';
  }

  String _prose(String body, {String cta = '', String href = ''}) {
    final text = formatRich(body);
    final link = _anchor(cta, href);
    if (text.isEmpty && link.isEmpty) return '';
    if (link.isEmpty) return '<p class="ia-lead">$text</p>';
    if (text.isEmpty) return '<p class="ia-lead">$link</p>';
    return '<p class="ia-lead">$text $link</p>';
  }

  String _hero(PageSection s, Map<String, String> uris, String? logoMediaId) {
    final mediaId = s.str('mediaId');
    final photo =
        mediaId.isNotEmpty &&
        s.str('fit', 'cover') == 'cover' &&
        s.str('frame') != 'logo';
    final logoSrc = (logoMediaId != null && logoMediaId.isNotEmpty)
        ? uris[logoMediaId]
        : null;
    final mark = logoSrc == null
        ? ''
        : '<img class="ia-hero-mark" src="$logoSrc" alt="${escapeAttr(s.str('logoAlt', s.str('headline')))}" decoding="async" fetchpriority="high" />';
    final headline = s.str('headline').trim();
    final ken = escapeAttr(s.str('kenBurns', photo ? 'off' : 'off'));
    final parallax = s.numValue('parallax', photo ? 0.08 : 0);
    final media = photo
        ? '<div class="ia-hero-media ia-ken-$ken" data-parallax="$parallax">${_media(mediaId, uris, alt: s.str('headline'), focalX: s.numValue('focalX', 0.5), focalY: s.numValue('focalY', 0.5), focalMobileX: s.numValue('focalMobileX', s.numValue('focalX', 0.5)), focalMobileY: s.numValue('focalMobileY', s.numValue('focalY', 0.5)), eager: true)}</div>'
        : '<div class="ia-hero-field" aria-hidden="true"></div>';
    final shade = photo
        ? '<div class="ia-hero-shade" style="--hero-overlay: rgba(0,0,0,${s.numValue('overlay', 0.28).clamp(0.0, 0.55)})"></div>'
        : '';
    return '''
<div class="ia-hero${photo ? '' : ' ia-hero-brand'}">
  $media
  $shade
  <div class="ia-hero-copy" data-reveal="${_reveal(s, 'up')}">
    $mark
    ${_kicker(s.str('kicker'))}
    ${headline.isEmpty ? '' : '<h1 class="ia-display">${formatRich(headline)}</h1>'}
    ${_prose(s.str('subhead'), cta: s.str('ctaLabel'), href: s.str('buttonHref'))}
  </div>
</div>
''';
  }

  String _statement(PageSection s) {
    final text = s.str('text');
    final linked = text.contains('](');
    return '''
<div class="ia-section ia-statement">
  <div class="ia-inner">
    <h2 class="ia-display" data-reveal="${linked ? 'up' : _reveal(s, 'words')}">${linked ? formatRich(text) : escapeHtml(text)}</h2>
  </div>
</div>
''';
  }

  String _mediaFrame(PageSection s, Map<String, String> uris) {
    final href = s.str('buttonHref').trim();
    final tag = href.isEmpty ? 'div' : 'a';
    final extra = href.isEmpty ? '' : ' ${hrefAttrs(href)}';
    return '<$tag class="ia-media ia-frame-${_frame(s)}" data-reveal="clip" style="--i:1" data-parallax="${s.numValue('parallax', 0.06)}"$extra>${_media(s.str('mediaId'), uris, alt: s.str('headline'), focalX: s.numValue('focalX', 0.5), focalY: s.numValue('focalY', 0.5), focalMobileX: s.numValue('focalMobileX', s.numValue('focalX', 0.5)), focalMobileY: s.numValue('focalMobileY', s.numValue('focalY', 0.5)))}</$tag>';
  }

  String _split(PageSection s, Map<String, String> uris) {
    final flip = s.flag('mediaOnRight', true) ? '' : ' is-flip';
    return '''
<div class="ia-section">
  <div class="ia-inner ia-split$flip">
    <div class="ia-split-copy" data-reveal="${_reveal(s)}">
      ${_kicker(s.str('kicker'))}
      <h2 class="ia-title">${formatRich(s.str('headline'))}</h2>
      ${_prose(s.str('body'), cta: s.str('ctaLabel'), href: s.str('buttonHref'))}
    </div>
    ${_mediaFrame(s, uris)}
  </div>
</div>
''';
  }

  String _sticky(PageSection s, Map<String, String> uris) {
    final cards = StringBuffer();
    final items = s.items('items');
    final list = items.isEmpty
        ? [
            {'caption': 'Momento'},
            {'caption': 'Momento'},
          ]
        : items;
    var i = 0;
    for (final item in list) {
      final caption = (item['caption'] as String?) ?? '';
      final headline = (item['headline'] as String?) ?? caption;
      final body = (item['body'] as String?) ?? '';
      final frame = escapeAttr(
        (item['frame'] as String?) ?? s.str('frame', 'auto'),
      );
      final number = (i + 1).toString().padLeft(2, '0');
      cards.write('''
<figure class="ia-sticky-item" data-reveal="rise" style="--i:$i">
  <div class="ia-sticky-card ia-frame-$frame">${_media(item['mediaId'] as String?, uris, alt: caption, focalX: (item['focalX'] as num?)?.toDouble() ?? 0.5, focalY: (item['focalY'] as num?)?.toDouble() ?? 0.5, focalMobileX: (item['focalMobileX'] as num?)?.toDouble(), focalMobileY: (item['focalMobileY'] as num?)?.toDouble())}</div>
  ${(headline.trim().isEmpty && body.trim().isEmpty) ? '' : '<figcaption class="ia-cap ia-chapter-cap"><span class="ia-chapter-n">$number</span><div>${headline.trim().isEmpty ? '' : '<strong>${escapeHtml(headline)}</strong>'}${body.trim().isEmpty ? '' : '<p>${formatRich(body)}</p>'}</div></figcaption>'}
</figure>
''');
      i += 1;
    }
    return '''
<div class="ia-section">
  <div class="ia-inner ia-sticky">
    <div class="ia-sticky-copy" data-reveal="${_reveal(s)}">
      ${_kicker(s.str('kicker'))}
      <h2 class="ia-title">${formatRich(s.str('headline'))}</h2>
      ${_prose(s.str('body'), cta: s.str('ctaLabel'), href: s.str('buttonHref'))}
    </div>
    <div class="ia-sticky-media">$cards</div>
  </div>
</div>
''';
  }

  String _gallery(PageSection s, Map<String, String> uris) {
    final film = s.str('layout') == 'filmstrip';
    final tiles = StringBuffer();
    var i = 0;
    for (final item in s.items('items')) {
      final caption = (item['caption'] as String?) ?? '';
      final frame = escapeAttr(
        (item['frame'] as String?) ?? s.str('frame', 'auto'),
      );
      tiles.write('''
<figure class="ia-tile ia-frame-$frame" data-reveal="clip" style="--i:$i">
  ${_media(item['mediaId'] as String?, uris, alt: caption, focalX: (item['focalX'] as num?)?.toDouble() ?? 0.5, focalY: (item['focalY'] as num?)?.toDouble() ?? 0.5, focalMobileX: (item['focalMobileX'] as num?)?.toDouble(), focalMobileY: (item['focalMobileY'] as num?)?.toDouble())}
  ${caption.trim().isEmpty ? '' : '<figcaption class="ia-cap">${formatRich(caption)}</figcaption>'}
</figure>
''');
      i += 1;
    }
    return '''
<div class="ia-section">
  <div class="ia-inner">
    <div class="ia-gallery-head" data-reveal="${_reveal(s)}">
      ${_kicker(s.str('kicker'))}
      <h2 class="ia-title">${formatRich(s.str('headline'))}</h2>
    </div>
    <div class="${film ? 'ia-film' : 'ia-grid'}">$tiles</div>
  </div>
</div>
''';
  }

  String _stats(PageSection s) {
    final cells = StringBuffer();
    var i = 0;
    for (final item in s.items('items')) {
      cells.write('''
<div data-reveal="${_reveal(s)}" style="--i:$i">
  <div class="ia-stat-value">${escapeHtml((item['value'] as String?) ?? '')}</div>
  <div class="ia-stat-label">${escapeHtml((item['label'] as String?) ?? '')}</div>
</div>
''');
      i += 1;
    }
    return '''
<div class="ia-section">
  <div class="ia-inner">
    ${_kicker(s.str('kicker'))}
    <div class="ia-stats">$cells</div>
  </div>
</div>
''';
  }

  String _quote(PageSection s) {
    return '''
<div class="ia-section">
  <div class="ia-inner ia-quote" data-reveal="${_reveal(s)}">
    <blockquote>${formatRich(s.str('quote'))}</blockquote>
    <p class="ia-cite">${escapeHtml(s.str('attribution'))}${s.str('role').trim().isEmpty ? '' : ' — ${escapeHtml(s.str('role'))}'}</p>
  </div>
</div>
''';
  }

  String _logos(PageSection s, Map<String, String> uris) {
    final cells = StringBuffer();
    final items = s.items('items');
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      final label = (item['label'] as String?) ?? '';
      final mediaId = item['mediaId'] as String?;
      final src = (mediaId != null && mediaId.isNotEmpty)
          ? uris[mediaId]
          : null;
      final href = (item['href'] as String?) ?? '';
      var inner = src == null
          ? escapeHtml(label)
          : '<img src="$src" alt="${escapeAttr(label)}" />';
      if (href.trim().isNotEmpty) {
        inner = '<a ${hrefAttrs(href)}>$inner</a>';
      }
      cells.write(
        '<div class="ia-logo" data-reveal="${_reveal(s)}" style="--i:$i">$inner</div>',
      );
    }
    return '''
<div class="ia-section">
  <div class="ia-inner">
    <div data-reveal="${_reveal(s)}" style="margin-bottom:36px">
      ${_kicker(s.str('kicker'))}
      <h2 class="ia-title">${formatRich(s.str('headline'))}</h2>
    </div>
    <div class="ia-logos">$cells</div>
  </div>
</div>
''';
  }

  String _cta(PageSection s) {
    return '''
<div class="ia-cta">
  <div class="ia-inner" data-reveal="${_reveal(s)}">
    ${_kicker(s.str('kicker'))}
    <h2 class="ia-display">${formatRich(s.str('headline'))}</h2>
    ${_prose(s.str('body'), cta: s.str('buttonLabel'), href: s.str('buttonHref'))}
  </div>
</div>
''';
  }

  String _bleed(PageSection s, Map<String, String> uris) {
    final cap = s.str('caption').trim();
    final ken = escapeAttr(s.str('kenBurns', 'slow'));
    return '''
<div class="ia-bleed">
  <div class="ia-bleed-media ia-ken-$ken">${_media(s.str('mediaId'), uris, alt: cap, focalX: s.numValue('focalX', 0.5), focalY: s.numValue('focalY', 0.5), focalMobileX: s.numValue('focalMobileX', s.numValue('focalX', 0.5)), focalMobileY: s.numValue('focalMobileY', s.numValue('focalY', 0.5)))}</div>
  ${cap.isEmpty ? '' : '<p class="ia-bleed-cap">${escapeHtml(cap)}</p>'}
</div>
''';
  }

  String _columns(PageSection s) {
    final cells = StringBuffer();
    final items = s.items('items');
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      final h = (item['headline'] as String?) ?? '';
      final b = (item['body'] as String?) ?? '';
      final href = (item['href'] as String?) ?? '';
      final n = (i + 1).toString().padLeft(2, '0');
      final more = _anchor(
        (item['linkLabel'] as String?)?.trim().isNotEmpty == true
            ? '${item['linkLabel']}'
            : (href.trim().isEmpty ? '' : 'Ver'),
        href,
        'ia-link',
      );
      cells.write('''
<div class="ia-col" data-reveal="${_reveal(s)}" style="--i:$i">
  <span class="ia-idx">$n</span>
  ${h.trim().isEmpty ? '' : '<h3 class="ia-title">${formatRich(h)}</h3>'}
  ${b.trim().isEmpty ? '' : '<p class="ia-lead">${formatRich(b)}</p>'}
  $more
</div>
''');
    }
    return '''
<div class="ia-section">
  <div class="ia-inner">
    ${_kicker(s.str('kicker'))}
    <div class="ia-cols" data-n="${items.length}">$cells</div>
  </div>
</div>
''';
  }

  String _rule(PageSection s) {
    final label = s.str('label').trim();
    return '''
<div class="ia-rule">
  <span></span>
  ${label.isEmpty ? '' : '<em>${escapeHtml(label)}</em>'}
  <span></span>
</div>
''';
  }

  String _band(PageSection s, Map<String, String> uris) {
    final media = s.str('mediaId');
    final img = media.isEmpty
        ? ''
        : '<div class="ia-band-media ia-frame-logo">${_media(media, uris)}</div>';
    return '''
<div class="ia-band">
  $img
  <p>${formatRich(s.str('text'))}</p>
</div>
''';
  }
}
