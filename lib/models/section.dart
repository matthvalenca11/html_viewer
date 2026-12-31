enum SectionType {
  cinematicHero,
  statement,
  mediaSplit,
  stickyFeature,
  gallery,
  stats,
  quote,
  logoGrid,
  ctaClose,
  fullBleed,
  columns,
  rule,
  captionBand;

  String get label => switch (this) {
    SectionType.cinematicHero => 'Hero',
    SectionType.statement => 'Frase',
    SectionType.mediaSplit => 'Split',
    SectionType.stickyFeature => 'Sticky',
    SectionType.gallery => 'Galeria',
    SectionType.stats => 'Números',
    SectionType.quote => 'Citação',
    SectionType.logoGrid => 'Marcas',
    SectionType.ctaClose => 'Fecho',
    SectionType.fullBleed => 'Tela',
    SectionType.columns => 'Colunas',
    SectionType.rule => 'Traço',
    SectionType.captionBand => 'Faixa',
  };

  List<(String, String)> get variants => switch (this) {
    SectionType.cinematicHero => const [
      ('brand', 'Marca'),
      ('product', 'Produto'),
      ('photo', 'Foto'),
      ('minimal', 'Minimal'),
    ],
    SectionType.mediaSplit => const [
      ('editorial', 'Editorial'),
      ('product', 'Produto'),
      ('asymmetric', 'Assimétrico'),
      ('bold', 'Impositivo'),
    ],
    SectionType.gallery => const [
      ('mosaic', 'Mosaico'),
      ('film', 'Filme'),
      ('showcase', 'Showcase'),
      ('compare', 'Comparação'),
    ],
    SectionType.stickyFeature => const [
      ('chapters', 'Capítulos'),
      ('product', 'Produto'),
      ('timeline', 'Timeline'),
    ],
    SectionType.ctaClose => const [
      ('manifesto', 'Manifesto'),
      ('contact', 'Contato'),
      ('brand', 'Marca'),
    ],
    _ => const [],
  };
}

class PageSection {
  PageSection({
    required this.id,
    required this.type,
    Map<String, dynamic>? props,
  }) : props = props ?? defaultProps(type);

  final String id;
  final SectionType type;
  final Map<String, dynamic> props;

  PageSection copyWith({Map<String, dynamic>? props}) {
    return PageSection(
      id: id,
      type: type,
      props: props ?? Map<String, dynamic>.from(this.props),
    );
  }

  PageSection withProp(String key, dynamic value) {
    final next = Map<String, dynamic>.from(props);
    if (value == null) {
      next.remove(key);
    } else {
      next[key] = value;
    }
    return copyWith(props: next);
  }

  String str(String key, [String fallback = '']) =>
      (props[key] as String?) ?? fallback;

  bool flag(String key, [bool fallback = false]) =>
      (props[key] as bool?) ?? fallback;

  double numValue(String key, [double fallback = 0]) =>
      (props[key] as num?)?.toDouble() ?? fallback;

  List<Map<String, dynamic>> items(String key) {
    final raw = props[key];
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.name,
    'props': props,
  };

  factory PageSection.fromJson(Map<String, dynamic> json) {
    final name = json['type'] as String? ?? SectionType.statement.name;
    return PageSection(
      id: json['id'] as String,
      type: SectionType.values.firstWhere(
        (e) => e.name == name,
        orElse: () => SectionType.statement,
      ),
      props: Map<String, dynamic>.from(json['props'] as Map? ?? {}),
    );
  }

  static Map<String, dynamic> defaultProps(SectionType type) {
    switch (type) {
      case SectionType.cinematicHero:
        return {
          'kicker': '',
          'headline': 'Título',
          'subhead': '',
          'overlay': 0.42,
          'ctaLabel': '',
          'place': 'end',
          'fit': 'cover',
          'frame': 'wide',
          'variant': 'brand',
        };
      case SectionType.statement:
        return {'text': 'Frase'};
      case SectionType.mediaSplit:
        return {
          'kicker': '',
          'headline': 'Título',
          'body': '',
          'mediaOnRight': true,
          'fit': 'contain',
          'frame': 'auto',
          'variant': 'editorial',
        };
      case SectionType.stickyFeature:
        return {
          'kicker': '',
          'headline': 'Título',
          'body': '',
          'frame': 'auto',
          'variant': 'chapters',
          'items': [
            {'headline': '', 'body': '', 'caption': ''},
            {'headline': '', 'body': '', 'caption': ''},
          ],
        };
      case SectionType.gallery:
        return {
          'kicker': '',
          'headline': '',
          'layout': 'grid',
          'frame': 'auto',
          'variant': 'mosaic',
          'items': [
            {'caption': ''},
            {'caption': ''},
            {'caption': ''},
          ],
        };
      case SectionType.stats:
        return {
          'kicker': '',
          'items': [
            {'value': '0', 'label': ''},
            {'value': '0', 'label': ''},
            {'value': '0', 'label': ''},
          ],
        };
      case SectionType.quote:
        return {'quote': 'Citação', 'attribution': '', 'role': ''};
      case SectionType.logoGrid:
        return {
          'kicker': '',
          'headline': '',
          'items': [
            {'label': ''},
            {'label': ''},
            {'label': ''},
            {'label': ''},
          ],
        };
      case SectionType.ctaClose:
        return {
          'kicker': '',
          'headline': 'Título',
          'body': '',
          'buttonLabel': '',
          'buttonHref': '',
          'variant': 'manifesto',
        };
      case SectionType.fullBleed:
        return {'caption': '', 'fit': 'cover', 'frame': 'wide'};
      case SectionType.columns:
        return {
          'kicker': '',
          'items': [
            {'headline': 'I', 'body': ''},
            {'headline': 'II', 'body': ''},
            {'headline': 'III', 'body': ''},
          ],
        };
      case SectionType.rule:
        return {'label': ''};
      case SectionType.captionBand:
        return {'text': ''};
    }
  }
}
