import 'media.dart';

enum ThemePreset {
  porcelain,
  midnight,
  editorial,
  productLight,
  atelier,
  glacier,
  ink,
  grove;

  String get label => switch (this) {
    ThemePreset.porcelain => 'Porcelain',
    ThemePreset.midnight => 'Midnight',
    ThemePreset.editorial => 'Editorial',
    ThemePreset.productLight => 'Product',
    ThemePreset.atelier => 'Atelier',
    ThemePreset.glacier => 'Glacier',
    ThemePreset.ink => 'Ink',
    ThemePreset.grove => 'Grove',
  };

  String get blurb => switch (this) {
    ThemePreset.porcelain => 'Clareza Apple: cinza-luz e azul.',
    ThemePreset.midnight => 'Cinema escuro, contraste alto.',
    ThemePreset.editorial => 'Papel quente, ritmo de revista.',
    ThemePreset.productLight => 'Produto em fundo branco, cobre.',
    ThemePreset.atelier => 'Estúdio noturno, ouro velho.',
    ThemePreset.glacier => 'Gelo, vidro e azul-água.',
    ThemePreset.ink => 'Tinta e creme, alto contraste.',
    ThemePreset.grove => 'Institucional verde-floresta.',
  };

  String get swatch => ThemeTokens.of(this).accent;
}

enum PaletteHarmony {
  analogous,
  restrainedComplement,
  monochrome;

  String get label => switch (this) {
    PaletteHarmony.analogous => 'Análoga',
    PaletteHarmony.restrainedComplement => 'Contraste',
    PaletteHarmony.monochrome => 'Monocromática',
  };
}

enum TypographyStyle {
  modern,
  editorial,
  technical,
  humanist;

  String get label => switch (this) {
    TypographyStyle.modern => 'Moderna',
    TypographyStyle.editorial => 'Editorial',
    TypographyStyle.technical => 'Técnica',
    TypographyStyle.humanist => 'Humanista',
  };
}

enum FontChoice {
  system,
  humanist,
  rounded,
  editorial,
  technical,
  condensed;

  String get label => switch (this) {
    FontChoice.system => 'Sistema',
    FontChoice.humanist => 'Humanista',
    FontChoice.rounded => 'Arredondada',
    FontChoice.editorial => 'Serifada',
    FontChoice.technical => 'Monoespaçada',
    FontChoice.condensed => 'Condensada',
  };

  String get css => switch (this) {
    FontChoice.system =>
      '-apple-system, BlinkMacSystemFont, "SF Pro Text", "Segoe UI", Helvetica, Arial, sans-serif',
    FontChoice.humanist =>
      '"Avenir Next", Avenir, "Trebuchet MS", -apple-system, sans-serif',
    FontChoice.rounded =>
      'ui-rounded, "SF Pro Rounded", "Avenir Next", -apple-system, sans-serif',
    FontChoice.editorial => 'Georgia, "Times New Roman", Times, serif',
    FontChoice.technical =>
      'ui-monospace, "SFMono-Regular", Menlo, Consolas, monospace',
    FontChoice.condensed =>
      '"Arial Narrow", "Avenir Next Condensed", "Roboto Condensed", sans-serif',
  };
}

enum BackgroundStyle {
  quiet,
  aura,
  bands,
  paper;

  String get label => switch (this) {
    BackgroundStyle.quiet => 'Calmo',
    BackgroundStyle.aura => 'Aura',
    BackgroundStyle.bands => 'Faixas',
    BackgroundStyle.paper => 'Papel',
  };
}

enum PageWidth {
  compact,
  standard,
  expansive;

  String get label => switch (this) {
    PageWidth.compact => 'Compacta',
    PageWidth.standard => 'Padrão',
    PageWidth.expansive => 'Expansiva',
  };

  String get css => switch (this) {
    PageWidth.compact => '980px',
    PageWidth.standard => '1180px',
    PageWidth.expansive => '1380px',
  };
}

enum MotionProfile {
  precise,
  cinematic,
  editorial,
  organic;

  String get label => switch (this) {
    MotionProfile.precise => 'Preciso',
    MotionProfile.cinematic => 'Cinema',
    MotionProfile.editorial => 'Editorial',
    MotionProfile.organic => 'Orgânico',
  };
}

enum Density {
  compact,
  regular,
  generous;

  String get label => switch (this) {
    Density.compact => 'Compacto',
    Density.regular => 'Regular',
    Density.generous => 'Generoso',
  };
}

enum TypeScale {
  quiet,
  regular,
  monumental;

  String get label => switch (this) {
    TypeScale.quiet => 'Contida',
    TypeScale.regular => 'Regular',
    TypeScale.monumental => 'Monumental',
  };
}

enum RadiusScale {
  sharp,
  soft,
  round;

  String get label => switch (this) {
    RadiusScale.sharp => 'Reta',
    RadiusScale.soft => 'Suave',
    RadiusScale.round => 'Redonda',
  };
}

class ThemeTokens {
  const ThemeTokens({
    required this.bg,
    required this.surface,
    required this.text,
    required this.muted,
    required this.accent,
    required this.line,
    required this.heroOverlay,
    required this.onHero,
  });

  final String bg;
  final String surface;
  final String text;
  final String muted;
  final String accent;
  final String line;
  final String heroOverlay;
  final String onHero;

  static ThemeTokens of(
    ThemePreset preset, {
    String? accentOverride,
    String? bgOverride,
    String? surfaceOverride,
    String? textOverride,
    String? mutedOverride,
  }) {
    String? hex(String? raw) {
      if (raw == null) return null;
      final t = raw.trim();
      if (t.isEmpty) return null;
      return t.startsWith('#') ? t : '#$t';
    }

    final base = switch (preset) {
      ThemePreset.porcelain => const ThemeTokens(
        bg: '#f5f5f7',
        surface: '#ffffff',
        text: '#1d1d1f',
        muted: '#6e6e73',
        accent: '#0071e3',
        line: 'rgba(29,29,31,0.08)',
        heroOverlay: 'rgba(0,0,0,0.28)',
        onHero: '#f5f5f7',
      ),
      ThemePreset.midnight => const ThemeTokens(
        bg: '#000000',
        surface: '#161617',
        text: '#f5f5f7',
        muted: '#a1a1a6',
        accent: '#2997ff',
        line: 'rgba(255,255,255,0.1)',
        heroOverlay: 'rgba(0,0,0,0.45)',
        onHero: '#f5f5f7',
      ),
      ThemePreset.editorial => const ThemeTokens(
        bg: '#f4efe6',
        surface: '#fffdf8',
        text: '#1c1917',
        muted: '#78716c',
        accent: '#b45309',
        line: 'rgba(28,25,23,0.1)',
        heroOverlay: 'rgba(28,25,23,0.38)',
        onHero: '#faf6ef',
      ),
      ThemePreset.productLight => const ThemeTokens(
        bg: '#ffffff',
        surface: '#f5f5f7',
        text: '#1d1d1f',
        muted: '#86868b',
        accent: '#bf4800',
        line: 'rgba(29,29,31,0.08)',
        heroOverlay: 'rgba(0,0,0,0.22)',
        onHero: '#ffffff',
      ),
      ThemePreset.atelier => const ThemeTokens(
        bg: '#14110e',
        surface: '#1f1a16',
        text: '#f3e8d8',
        muted: '#b9a48c',
        accent: '#c9a227',
        line: 'rgba(243,232,216,0.12)',
        heroOverlay: 'rgba(0,0,0,0.5)',
        onHero: '#f6edd8',
      ),
      ThemePreset.glacier => const ThemeTokens(
        bg: '#eef4f7',
        surface: '#ffffff',
        text: '#16303a',
        muted: '#5b7380',
        accent: '#1a7a86',
        line: 'rgba(22,48,58,0.1)',
        heroOverlay: 'rgba(12,32,40,0.34)',
        onHero: '#f4fbfc',
      ),
      ThemePreset.ink => const ThemeTokens(
        bg: '#f6f1e7',
        surface: '#fffaf1',
        text: '#111111',
        muted: '#5a5348',
        accent: '#111111',
        line: 'rgba(17,17,17,0.12)',
        heroOverlay: 'rgba(0,0,0,0.4)',
        onHero: '#f6f1e7',
      ),
      ThemePreset.grove => const ThemeTokens(
        bg: '#eef2ea',
        surface: '#ffffff',
        text: '#1b2a1d',
        muted: '#5d6b5c',
        accent: '#2f6b3a',
        line: 'rgba(27,42,29,0.1)',
        heroOverlay: 'rgba(16,32,18,0.36)',
        onHero: '#f3f7ef',
      ),
    };
    return ThemeTokens(
      bg: hex(bgOverride) ?? base.bg,
      surface: hex(surfaceOverride) ?? base.surface,
      text: hex(textOverride) ?? base.text,
      muted: hex(mutedOverride) ?? base.muted,
      accent: hex(accentOverride) ?? base.accent,
      line: base.line,
      heroOverlay: base.heroOverlay,
      onHero: base.onHero,
    );
  }
}

class PageTheme {
  const PageTheme({
    this.preset = ThemePreset.porcelain,
    this.accentOverride,
    this.secondaryOverride,
    this.bgOverride,
    this.surfaceOverride,
    this.textOverride,
    this.mutedOverride,
    this.logoMediaId,
    this.motion = 1.0,
    this.density = Density.regular,
    this.typeScale = TypeScale.regular,
    this.radius = RadiusScale.soft,
    this.typography = TypographyStyle.modern,
    this.displayFont = FontChoice.system,
    this.bodyFont = FontChoice.system,
    this.background = BackgroundStyle.aura,
    this.pageWidth = PageWidth.standard,
    this.motionProfile = MotionProfile.precise,
    this.sectionFocus = false,
  });

  final ThemePreset preset;
  final String? accentOverride;
  final String? secondaryOverride;
  final String? bgOverride;
  final String? surfaceOverride;
  final String? textOverride;
  final String? mutedOverride;
  final String? logoMediaId;
  final double motion;
  final Density density;
  final TypeScale typeScale;
  final RadiusScale radius;
  final TypographyStyle typography;
  final FontChoice displayFont;
  final FontChoice bodyFont;
  final BackgroundStyle background;
  final PageWidth pageWidth;
  final MotionProfile motionProfile;
  final bool sectionFocus;

  ThemeTokens get tokens => ThemeTokens.of(
    preset,
    accentOverride: accentOverride,
    bgOverride: bgOverride,
    surfaceOverride: surfaceOverride,
    textOverride: textOverride,
    mutedOverride: mutedOverride,
  );

  String get padCss => switch (density) {
    Density.compact => 'clamp(20px, 4.2vw, 56px)',
    Density.regular => 'clamp(28px, 6vw, 88px)',
    Density.generous => 'clamp(36px, 7.4vw, 112px)',
  };

  String get displayCss => switch (typeScale) {
    TypeScale.quiet => 'clamp(2.1rem, 5.2vw, 4.4rem)',
    TypeScale.regular => 'clamp(2.6rem, 7.4vw, 6.4rem)',
    TypeScale.monumental => 'clamp(3.1rem, 9vw, 8.2rem)',
  };

  String get radiusCss => switch (radius) {
    RadiusScale.sharp => '6px',
    RadiusScale.soft => '22px',
    RadiusScale.round => '36px',
  };

  PageTheme copyWith({
    ThemePreset? preset,
    String? accentOverride,
    String? secondaryOverride,
    String? bgOverride,
    String? surfaceOverride,
    String? textOverride,
    String? mutedOverride,
    String? logoMediaId,
    double? motion,
    Density? density,
    TypeScale? typeScale,
    RadiusScale? radius,
    TypographyStyle? typography,
    FontChoice? displayFont,
    FontChoice? bodyFont,
    BackgroundStyle? background,
    PageWidth? pageWidth,
    MotionProfile? motionProfile,
    bool? sectionFocus,
    bool clearAccent = false,
    bool clearSecondary = false,
    bool clearBackground = false,
    bool clearSurface = false,
    bool clearText = false,
    bool clearMuted = false,
    bool clearLogo = false,
  }) {
    return PageTheme(
      preset: preset ?? this.preset,
      accentOverride: clearAccent
          ? null
          : (accentOverride ?? this.accentOverride),
      secondaryOverride: clearSecondary
          ? null
          : (secondaryOverride ?? this.secondaryOverride),
      bgOverride: clearBackground ? null : (bgOverride ?? this.bgOverride),
      surfaceOverride: clearSurface
          ? null
          : (surfaceOverride ?? this.surfaceOverride),
      textOverride: clearText ? null : (textOverride ?? this.textOverride),
      mutedOverride: clearMuted ? null : (mutedOverride ?? this.mutedOverride),
      logoMediaId: clearLogo ? null : (logoMediaId ?? this.logoMediaId),
      motion: motion ?? this.motion,
      density: density ?? this.density,
      typeScale: typeScale ?? this.typeScale,
      radius: radius ?? this.radius,
      typography: typography ?? this.typography,
      displayFont: displayFont ?? this.displayFont,
      bodyFont: bodyFont ?? this.bodyFont,
      background: background ?? this.background,
      pageWidth: pageWidth ?? this.pageWidth,
      motionProfile: motionProfile ?? this.motionProfile,
      sectionFocus: sectionFocus ?? this.sectionFocus,
    );
  }

  Map<String, dynamic> toJson() => {
    'preset': preset.name,
    'accentOverride': accentOverride,
    'secondaryOverride': secondaryOverride,
    'bgOverride': bgOverride,
    'surfaceOverride': surfaceOverride,
    'textOverride': textOverride,
    'mutedOverride': mutedOverride,
    'logoMediaId': logoMediaId,
    'motion': motion,
    'density': density.name,
    'typeScale': typeScale.name,
    'radius': radius.name,
    'typography': typography.name,
    'displayFont': displayFont.name,
    'bodyFont': bodyFont.name,
    'background': background.name,
    'pageWidth': pageWidth.name,
    'motionProfile': motionProfile.name,
    'sectionFocus': sectionFocus,
  };

  factory PageTheme.fromJson(Map<String, dynamic> json) {
    final name = json['preset'] as String? ?? ThemePreset.porcelain.name;
    T pick<T extends Enum>(List<T> values, String? raw, T fallback) {
      return values.firstWhere((e) => e.name == raw, orElse: () => fallback);
    }

    return PageTheme(
      preset: pick(ThemePreset.values, name, ThemePreset.porcelain),
      accentOverride: json['accentOverride'] as String?,
      secondaryOverride: json['secondaryOverride'] as String?,
      bgOverride: json['bgOverride'] as String?,
      surfaceOverride: json['surfaceOverride'] as String?,
      textOverride: json['textOverride'] as String?,
      mutedOverride: json['mutedOverride'] as String?,
      logoMediaId: json['logoMediaId'] as String?,
      motion: (json['motion'] as num?)?.toDouble() ?? 1.0,
      density: pick(
        Density.values,
        json['density'] as String?,
        Density.regular,
      ),
      typeScale: pick(
        TypeScale.values,
        json['typeScale'] as String?,
        TypeScale.regular,
      ),
      radius: pick(
        RadiusScale.values,
        json['radius'] as String?,
        RadiusScale.soft,
      ),
      typography: pick(
        TypographyStyle.values,
        json['typography'] as String?,
        TypographyStyle.modern,
      ),
      displayFont: pick(
        FontChoice.values,
        json['displayFont'] as String?,
        FontChoice.system,
      ),
      bodyFont: pick(
        FontChoice.values,
        json['bodyFont'] as String?,
        FontChoice.system,
      ),
      background: pick(
        BackgroundStyle.values,
        json['background'] as String?,
        BackgroundStyle.aura,
      ),
      pageWidth: pick(
        PageWidth.values,
        json['pageWidth'] as String?,
        PageWidth.standard,
      ),
      motionProfile: pick(
        MotionProfile.values,
        json['motionProfile'] as String?,
        MotionProfile.precise,
      ),
      sectionFocus: json['sectionFocus'] as bool? ?? false,
    );
  }

  PageTheme harmonizedWith(MediaAsset asset, PaletteHarmony harmony) {
    final colors = asset.palette.isEmpty ? const ['#777777'] : asset.palette;
    final base = colors.firstWhere(
      (c) => _saturation(c) > 0.18 && _luma(c) > 0.12 && _luma(c) < 0.9,
      orElse: () => colors.first,
    );
    final secondary = switch (harmony) {
      PaletteHarmony.analogous => _shiftHue(base, 28),
      PaletteHarmony.restrainedComplement => _shiftHue(base, 165),
      PaletteHarmony.monochrome => _mix(base, '#ffffff', 0.28),
    };
    final dark = asset.luminance < 0.34;
    return copyWith(
      accentOverride: base,
      secondaryOverride: secondary,
      bgOverride: dark
          ? _mix(base, '#050505', 0.82)
          : _mix(base, '#ffffff', 0.9),
      surfaceOverride: dark
          ? _mix(base, '#111111', 0.72)
          : _mix(base, '#ffffff', 0.96),
      textOverride: dark ? '#f7f7f5' : _mix(base, '#101113', 0.84),
      mutedOverride: dark ? '#b9bbb8' : _mix(base, '#687078', 0.72),
    );
  }
}

int _channel(String color, int start) => int.parse(
  color.replaceFirst('#', '').substring(start, start + 2),
  radix: 16,
);

double _luma(String color) =>
    (0.2126 * _channel(color, 0) +
        0.7152 * _channel(color, 2) +
        0.0722 * _channel(color, 4)) /
    255;

double _saturation(String color) {
  final values = [_channel(color, 0), _channel(color, 2), _channel(color, 4)];
  final max = values.reduce((a, b) => a > b ? a : b);
  final min = values.reduce((a, b) => a < b ? a : b);
  return max == 0 ? 0 : (max - min) / max;
}

String _mix(String a, String b, double amount) {
  String h(int start) {
    final value =
        (_channel(a, start) * (1 - amount) + _channel(b, start) * amount)
            .round()
            .clamp(0, 255);
    return value.toRadixString(16).padLeft(2, '0');
  }

  return '#${h(0)}${h(2)}${h(4)}';
}

String _shiftHue(String color, double degrees) {
  final r = _channel(color, 0) / 255;
  final g = _channel(color, 2) / 255;
  final b = _channel(color, 4) / 255;
  final max = [r, g, b].reduce((a, b) => a > b ? a : b);
  final min = [r, g, b].reduce((a, b) => a < b ? a : b);
  final d = max - min;
  var h = 0.0;
  if (d != 0) {
    if (max == r) {
      h = 60 * (((g - b) / d) % 6);
    } else if (max == g) {
      h = 60 * ((b - r) / d + 2);
    } else {
      h = 60 * ((r - g) / d + 4);
    }
  }
  h = (h + degrees) % 360;
  final s = max == 0 ? 0.0 : d / max;
  final v = max;
  final c = v * s;
  final x = c * (1 - (((h / 60) % 2) - 1).abs());
  final m = v - c;
  final rgb = switch ((h / 60).floor()) {
    0 => [c, x, 0.0],
    1 => [x, c, 0.0],
    2 => [0.0, c, x],
    3 => [0.0, x, c],
    4 => [x, 0.0, c],
    _ => [c, 0.0, x],
  };
  String hex(double n) =>
      ((n + m) * 255).round().clamp(0, 255).toRadixString(16).padLeft(2, '0');
  return '#${hex(rgb[0])}${hex(rgb[1])}${hex(rgb[2])}';
}
