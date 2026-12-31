import 'package:flutter/material.dart' show Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:html_viewer/data/page_recipes.dart';
import 'package:html_viewer/data/starter_catalog.dart';
import 'package:html_viewer/export/html_compiler.dart';
import 'package:html_viewer/export/html_escape.dart';
import 'package:html_viewer/models/project.dart';
import 'package:html_viewer/viewer/device_preset.dart';

void main() {
  test('compiler emite HTML autocontido com as nove seções', () {
    final project = Project(
      id: 'p1',
      title: 'Prova institucional',
      updatedAt: DateTime.utc(2026, 9, 5),
      theme: const PageTheme(preset: ThemePreset.midnight),
      sections: [
        for (final type in SectionType.values)
          PageSection(id: type.name, type: type),
      ],
    );
    final html = const HtmlCompiler().compile(project, dataUris: const {});
    expect(html, contains('<!doctype html>'));
    expect(html, contains('Prova institucional'));
    expect(html, contains('ia-hero'));
    expect(html, contains('ia-statement'));
    expect(html, contains('ia-split'));
    expect(html, contains('ia-sticky'));
    expect(html, contains('ia-grid'));
    expect(html, contains('ia-stats'));
    expect(html, contains('ia-quote'));
    expect(html, contains('ia-logos'));
    expect(html, contains('ia-cta'));
    expect(html, contains('ia-bleed'));
    expect(html, contains('ia-cols'));
    expect(html, contains('ia-rule'));
    expect(html, contains('ia-band'));
    expect(html, contains('IntersectionObserver'));
    expect(html, isNot(contains('fonts.googleapis.com')));
    expect(html, contains("data-section-id=\"cinematicHero\""));
  });

  test('presets trocam tokens de cor', () {
    final porcelain = Project.blank(preset: ThemePreset.porcelain);
    final midnight = Project.blank(preset: ThemePreset.midnight);
    const compiler = HtmlCompiler();
    final a = compiler.compile(porcelain, dataUris: const {});
    final b = compiler.compile(midnight, dataUris: const {});
    expect(a, contains('--bg: #f5f5f7'));
    expect(b, contains('--bg: #000000'));
    expect(a, contains('--display:'));
    expect(a, contains('--radius:'));
  });

  test('paleta personalizada pode voltar integralmente ao mood', () {
    const custom = PageTheme(
      accentOverride: '#112233',
      secondaryOverride: '#223344',
      bgOverride: '#334455',
      surfaceOverride: '#445566',
      textOverride: '#556677',
      mutedOverride: '#667788',
    );
    final reset = custom.copyWith(
      clearAccent: true,
      clearSecondary: true,
      clearBackground: true,
      clearSurface: true,
      clearText: true,
      clearMuted: true,
    );
    expect(reset.accentOverride, isNull);
    expect(reset.secondaryOverride, isNull);
    expect(reset.bgOverride, isNull);
    expect(reset.surfaceOverride, isNull);
    expect(reset.textOverride, isNull);
    expect(reset.mutedOverride, isNull);
  });

  test('moods novos entram no HTML', () {
    final atelier = Project.blank(preset: ThemePreset.atelier);
    final html = const HtmlCompiler().compile(atelier, dataUris: const {});
    expect(html, contains('--bg: #14110e'));
    expect(html, contains('data-reveal'));
  });

  test('ProGenia e Manejo compilam como páginas Folio', () {
    const compiler = HtmlCompiler();
    final when = DateTime.utc(2026, 9, 5);
    final progenia = compiler.compile(
      progeniaProject(when),
      dataUris: const {},
    );
    final manejo = compiler.compile(
      manejoProject(when),
      dataUris: const {'blog.jpg': 'data:image/jpeg;base64,AA=='},
    );

    expect(progenia, contains('ProGenia'));
    expect(progenia, contains('Labs virtuais'));
    expect(progenia, contains('ia-bleed'));
    expect(progenia, contains('ia-cols'));
    expect(progenia, contains('ia-tone-invert'));
    expect(progenia, contains('--accent: #30b0c9'));
    expect(progenia, contains('--accent-2: #025c7a'));
    expect(progenia, contains('--bg: #e8f4f8'));
    expect(progenia, contains('--font-display: "Avenir Next"'));
    expect(progenia, contains('--font-body: "Avenir Next"'));
    expect(
      progenia.lastIndexOf('--bg: #e8f4f8'),
      greaterThan(progenia.lastIndexOf('--bg: #f5f5f7')),
    );
    expect(progenia, contains('data-reveal="words"'));
    expect(progenia, contains('ia-mood-glacier'));
    expect(progenia, contains('ia-hero-brand'));
    expect(progenia, contains('ia-hero-mark'));
    expect(progenia, contains('ia-frame-screen'));
    expect(progenia, contains('ia-scroll-progress'));
    expect(progenia, contains('ia-media-sheen'));
    expect(progenia, contains('ia-media-focus'));
    expect(progenia, contains('ia-media-glide'));
    expect(progenia, contains('ia-transition-prism'));
    expect(progenia, contains('ia-transition-spotlight'));
    expect(progenia, contains('ia-transition-glow'));
    expect(progenia, contains('ia-bridge-word'));
    expect(progenia, contains('ia-bridge-orbit'));
    expect(progenia, contains('--max: 1180px'));
    expect(progenia, contains('data-n="6"'));
    expect(progenia, contains('data-reveal="clip"'));
    expect(progenia, isNot(contains('class="ia-nav"')));
    expect(progenia, contains('href="#pg-labs"'));
    expect(progenia, contains('class="ia-link"'));
    expect(progenia, contains('@media (prefers-reduced-motion: reduce)'));
    expect(progenia, isNot(contains('<script src=')));
    expect(progenia, isNot(contains('<link rel="stylesheet"')));
    expect(progenia, isNot(contains('src="http')));

    expect(manejo, contains('Manejo Inteligente'));
    expect(manejo, contains("Vaqueiro eletrônico"));
    expect(manejo, contains('ia-sticky'));
    expect(manejo, contains('--accent: #d32f2f'));
    expect(manejo, contains('--bg: #fdf2f2'));
    expect(manejo, contains('--font-display: -apple-system'));
    expect(manejo, contains('--font-body: "Avenir Next"'));
    expect(
      manejo.lastIndexOf('--bg: #fdf2f2'),
      greaterThan(manejo.lastIndexOf('--bg: #f5f5f7')),
    );
    expect(manejo, contains('data-reveal="blur"'));
    expect(manejo, contains('ia-media-focus'));
    expect(manejo, contains('ia-media-glide'));
    expect(manejo, contains('ia-transition-prism'));
    expect(manejo, contains('ia-transition-spotlight'));
    expect(manejo, contains('ia-transition-curtain'));
    expect(manejo, contains('ia-bridge-media'));
    expect(manejo, contains('ia-bridge-beam'));
    expect(manejo, contains('--max: 1180px'));
    expect(manejo, contains('href="#mi-solucao"'));
    expect(manejo, contains('href="https://manejo.in/blog"'));
    expect(manejo, contains('object-position:82.0% 12.0%'));
    expect(manejo, isNot(contains('<script src=')));
    expect(manejo, isNot(contains('src="http')));
  });

  test('PXA Polimix distribui o brochure em capítulos editáveis', () {
    final project = polimixProject(DateTime.utc(2026, 9, 6));
    final html = const HtmlCompiler().compile(
      project,
      dataUris: const {'hero.jpg': 'data:image/jpeg;base64,AA=='},
    );
    expect(project.sections, hasLength(14));
    expect(project.sections.first.str('kicker'), contains('ISCC'));
    expect(project.sections.last.str('mediaId'), 'qr.png');
    expect(html, contains('Innovation &amp; technology'));
    expect(html, contains('From end-of-life tires to circular value'));
    expect(html, contains('Recovered carbon black'));
    expect(html, contains('Tire pyrolysis oil'));
    expect(html, contains('Recovered steel'));
    expect(html, contains('Sustainability in practice'));
    expect(html, contains('28%'));
    expect(html, contains('ISO 14067'));
    expect(html, contains('No waste generated'));
    expect(html, contains('mailto:comercialpxa@polimix.com.br'));
    expect(html, contains('instagram.com/polimix'));
    expect(html, contains('https://www.polimix.com.br'));
    expect(html, contains('ia-transition-prism'));
    expect(html, contains('ia-transition-cycle'));
    expect(html, contains('ia-media-spin'));
    expect(html, contains('ia-frame-photo'));
    expect(
      project.sections.any((section) => section.str('mediaId') == 'wheel.png'),
      isTrue,
    );
  });

  test('texto rico vira âncora segura', () {
    expect(
      formatRich('Ver [labs](#pg-labs) agora'),
      contains('href="#pg-labs"'),
    );
    expect(formatRich('[x](javascript:alert(1))'), contains('href="#"'));
    expect(
      formatRich('[site](https://exemplo.com)'),
      contains('target="_blank"'),
    );
    expect(
      formatRich('fale comercialpxa@polimix.com.br agora'),
      contains('mailto:comercialpxa@polimix.com.br'),
    );
    expect(
      formatRich('siga @polimix hoje'),
      contains('instagram.com/polimix'),
    );
    expect(formatRich('veja www.polimix.com.br'), contains('https://www.polimix.com.br'));
    expect(
      hrefAttrs('mailto:comercialpxa@polimix.com.br'),
      isNot(contains('target="_blank"')),
    );
    expect(safeHref('javascript:alert(1)'), equals('#'));
    expect(safeHref('#pg-labs'), equals('#pg-labs'));
  });

  test('receitas geram arcos e variantes distintos', () {
    for (final recipe in PageRecipe.values) {
      final project = projectFromRecipe(recipe);
      final html = const HtmlCompiler().compile(project, dataUris: const {});
      expect(project.sections.length, greaterThanOrEqualTo(6));
      expect(html, contains('ia-v-'));
      expect(html, contains('ia-motion-'));
      expect(html, contains('ia-bg-'));
    }
  });

  test('foco da mídia vira object-position', () {
    final project = Project(
      id: 'focus',
      title: 'Foco',
      updatedAt: DateTime.utc(2026),
      theme: const PageTheme(),
      sections: [
        PageSection(
          id: 'hero',
          type: SectionType.cinematicHero,
          props: {
            ...PageSection.defaultProps(SectionType.cinematicHero),
            'mediaId': 'photo.jpg',
            'fit': 'cover',
            'frame': 'photo',
            'focalX': 0.22,
            'focalY': 0.78,
          },
        ),
      ],
    );
    final html = const HtmlCompiler().compile(
      project,
      dataUris: const {'photo.jpg': 'data:image/jpeg;base64,AA=='},
    );
    expect(html, contains('object-position:22.0% 78.0%'));
  });

  test('simuladores usam viewports previsíveis', () {
    expect(PreviewDevice.phonePortrait.viewport, const Size(390, 844));
    expect(PreviewDevice.tabletLandscape.viewport, const Size(1180, 820));
    expect(PreviewDevice.desktop.viewport, const Size(1440, 900));
    expect(PreviewDevice.responsive.viewport, isNull);
  });
}
