import 'package:flutter/material.dart';

import '../models/media.dart';
import '../models/section.dart';
import '../models/theme.dart';
import 'editor_controller.dart';

enum _InspectorTab { section, page }

enum _PageRhythm { compact, balanced, cinematic }

class InspectorPanel extends StatefulWidget {
  const InspectorPanel({super.key, required this.controller});

  final EditorController controller;

  @override
  State<InspectorPanel> createState() => _InspectorPanelState();
}

class _InspectorPanelState extends State<InspectorPanel> {
  _InspectorTab tab = _InspectorTab.section;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;
        final section = controller.selected;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            SegmentedButton<_InspectorTab>(
              segments: const [
                ButtonSegment(
                  value: _InspectorTab.section,
                  icon: Icon(Icons.dashboard_customize_outlined),
                  label: Text('Seção'),
                ),
                ButtonSegment(
                  value: _InspectorTab.page,
                  icon: Icon(Icons.palette_outlined),
                  label: Text('Página'),
                ),
              ],
              selected: {tab},
              showSelectedIcon: false,
              onSelectionChanged: (value) => setState(() => tab = value.first),
            ),
            const SizedBox(height: 18),
            if (tab == _InspectorTab.page) ...[
              Row(
                children: [
                  const Icon(Icons.auto_awesome, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Identidade',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _ThemeFields(controller: controller),
            ] else if (section == null)
              const _EmptySection()
            else ...[
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          section.type.label,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          _sectionSummary(section),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Duplicar',
                    onPressed: () => controller.duplicateSection(section.id),
                    icon: const Icon(Icons.copy_outlined),
                  ),
                  IconButton(
                    tooltip: 'Remover',
                    onPressed: controller.project.sections.length <= 1
                        ? null
                        : () => controller.removeSection(section.id),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _SectionFields(controller: controller, section: section),
            ],
          ],
        );
      },
    );
  }
}

class _EmptySection extends StatelessWidget {
  const _EmptySection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(
            Icons.touch_app_outlined,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 10),
          const Text('Escolha uma seção'),
        ],
      ),
    );
  }
}

String _sectionSummary(PageSection section) {
  for (final key in const ['headline', 'text', 'quote', 'caption', 'kicker']) {
    final value = section.str(key).trim();
    if (value.isNotEmpty) return value;
  }
  return 'Sem título';
}

class _ThemeFields extends StatelessWidget {
  const _ThemeFields({required this.controller});

  final EditorController controller;

  @override
  Widget build(BuildContext context) {
    final theme = controller.project.theme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<ThemePreset>(
          key: ValueKey(theme.preset),
          initialValue: theme.preset,
          decoration: const InputDecoration(labelText: 'Mood'),
          items: [
            for (final p in ThemePreset.values)
              DropdownMenuItem(value: p, child: Text(p.label)),
          ],
          onChanged: (v) {
            if (v != null) controller.setTheme(theme.copyWith(preset: v));
          },
        ),
        const SizedBox(height: 12),
        _themeColorField(
          theme: theme,
          value: theme.accentOverride,
          label: 'Cor principal',
          fallback: theme.tokens.accent,
          set: (value, clear) =>
              theme.copyWith(accentOverride: value, clearAccent: clear),
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Ritmo visual',
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ),
        const SizedBox(height: 8),
        SegmentedButton<_PageRhythm>(
          segments: const [
            ButtonSegment(value: _PageRhythm.compact, label: Text('Enxuto')),
            ButtonSegment(
              value: _PageRhythm.balanced,
              label: Text('Equilíbrio'),
            ),
            ButtonSegment(value: _PageRhythm.cinematic, label: Text('Impacto')),
          ],
          selected: {_rhythmOf(theme)},
          showSelectedIcon: false,
          onSelectionChanged: (selection) {
            final next = selection.first;
            controller.setTheme(switch (next) {
              _PageRhythm.compact => theme.copyWith(
                density: Density.compact,
                typeScale: TypeScale.regular,
              ),
              _PageRhythm.balanced => theme.copyWith(
                density: Density.regular,
                typeScale: TypeScale.regular,
              ),
              _PageRhythm.cinematic => theme.copyWith(
                density: Density.generous,
                typeScale: TypeScale.monumental,
              ),
            });
          },
        ),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(top: 4, bottom: 8),
          leading: const Icon(Icons.color_lens_outlined, size: 20),
          title: const Text('Paleta completa'),
          subtitle: const Text('Cores de fundo, superfície e texto'),
          children: [
            _themeColorField(
              theme: theme,
              value: theme.secondaryOverride,
              label: 'Cor secundária',
              fallback: theme.tokens.accent,
              set: (value, clear) => theme.copyWith(
                secondaryOverride: value,
                clearSecondary: clear,
              ),
            ),
            _themeColorField(
              theme: theme,
              value: theme.bgOverride,
              label: 'Fundo da página',
              fallback: theme.tokens.bg,
              set: (value, clear) =>
                  theme.copyWith(bgOverride: value, clearBackground: clear),
            ),
            _themeColorField(
              theme: theme,
              value: theme.surfaceOverride,
              label: 'Superfícies',
              fallback: theme.tokens.surface,
              set: (value, clear) =>
                  theme.copyWith(surfaceOverride: value, clearSurface: clear),
            ),
            _themeColorField(
              theme: theme,
              value: theme.textOverride,
              label: 'Texto principal',
              fallback: theme.tokens.text,
              set: (value, clear) =>
                  theme.copyWith(textOverride: value, clearText: clear),
            ),
            _themeColorField(
              theme: theme,
              value: theme.mutedOverride,
              label: 'Texto secundário',
              fallback: theme.tokens.muted,
              set: (value, clear) =>
                  theme.copyWith(mutedOverride: value, clearMuted: clear),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => controller.setTheme(
                  theme.copyWith(
                    clearAccent: true,
                    clearSecondary: true,
                    clearBackground: true,
                    clearSurface: true,
                    clearText: true,
                    clearMuted: true,
                  ),
                ),
                icon: const Icon(Icons.restart_alt),
                label: const Text('Usar cores do mood'),
              ),
            ),
          ],
        ),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(top: 4, bottom: 8),
          leading: const Icon(Icons.aspect_ratio_outlined, size: 20),
          title: const Text('Escala e formato'),
          subtitle: const Text('Espaços, largura e cantos'),
          children: [
            DropdownButtonFormField<Density>(
              key: ValueKey(theme.density),
              initialValue: theme.density,
              decoration: const InputDecoration(labelText: 'Densidade'),
              items: [
                for (final d in Density.values)
                  DropdownMenuItem(value: d, child: Text(d.label)),
              ],
              onChanged: (v) {
                if (v != null) controller.setTheme(theme.copyWith(density: v));
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<PageWidth>(
              key: ValueKey(theme.pageWidth),
              initialValue: theme.pageWidth,
              decoration: const InputDecoration(labelText: 'Largura da página'),
              items: [
                for (final width in PageWidth.values)
                  DropdownMenuItem(value: width, child: Text(width.label)),
              ],
              onChanged: (v) {
                if (v != null) {
                  controller.setTheme(theme.copyWith(pageWidth: v));
                }
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<RadiusScale>(
              key: ValueKey(theme.radius),
              initialValue: theme.radius,
              decoration: const InputDecoration(labelText: 'Cantos'),
              items: [
                for (final d in RadiusScale.values)
                  DropdownMenuItem(value: d, child: Text(d.label)),
              ],
              onChanged: (v) {
                if (v != null) {
                  controller.setTheme(theme.copyWith(radius: v));
                }
              },
            ),
          ],
        ),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(top: 4, bottom: 8),
          leading: const Icon(Icons.text_fields, size: 20),
          title: const Text('Tipografia'),
          subtitle: const Text('Escala, voz e famílias'),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  ActionChip(
                    label: const Text('Contemporânea'),
                    onPressed: () => controller.setTheme(
                      theme.copyWith(
                        typography: TypographyStyle.modern,
                        displayFont: FontChoice.system,
                        bodyFont: FontChoice.system,
                      ),
                    ),
                  ),
                  ActionChip(
                    label: const Text('Humana'),
                    onPressed: () => controller.setTheme(
                      theme.copyWith(
                        typography: TypographyStyle.humanist,
                        displayFont: FontChoice.humanist,
                        bodyFont: FontChoice.humanist,
                      ),
                    ),
                  ),
                  ActionChip(
                    label: const Text('Editorial'),
                    onPressed: () => controller.setTheme(
                      theme.copyWith(
                        typography: TypographyStyle.editorial,
                        displayFont: FontChoice.editorial,
                        bodyFont: FontChoice.humanist,
                      ),
                    ),
                  ),
                  ActionChip(
                    label: const Text('Técnica'),
                    onPressed: () => controller.setTheme(
                      theme.copyWith(
                        typography: TypographyStyle.technical,
                        displayFont: FontChoice.rounded,
                        bodyFont: FontChoice.technical,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TypeScale>(
              key: ValueKey(theme.typeScale),
              initialValue: theme.typeScale,
              decoration: const InputDecoration(labelText: 'Tipografia'),
              items: [
                for (final d in TypeScale.values)
                  DropdownMenuItem(value: d, child: Text(d.label)),
              ],
              onChanged: (v) {
                if (v != null) {
                  controller.setTheme(theme.copyWith(typeScale: v));
                }
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TypographyStyle>(
              key: ValueKey(theme.typography),
              initialValue: theme.typography,
              decoration: const InputDecoration(labelText: 'Voz'),
              items: [
                for (final item in TypographyStyle.values)
                  DropdownMenuItem(value: item, child: Text(item.label)),
              ],
              onChanged: (v) {
                if (v != null) {
                  controller.setTheme(theme.copyWith(typography: v));
                }
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<FontChoice>(
              key: ValueKey('display-${theme.displayFont.name}'),
              initialValue: theme.displayFont,
              decoration: const InputDecoration(labelText: 'Fonte dos títulos'),
              items: [
                for (final item in FontChoice.values)
                  DropdownMenuItem(value: item, child: Text(item.label)),
              ],
              onChanged: (v) {
                if (v != null) {
                  controller.setTheme(theme.copyWith(displayFont: v));
                }
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<FontChoice>(
              key: ValueKey('body-${theme.bodyFont.name}'),
              initialValue: theme.bodyFont,
              decoration: const InputDecoration(labelText: 'Fonte do texto'),
              items: [
                for (final item in FontChoice.values)
                  DropdownMenuItem(value: item, child: Text(item.label)),
              ],
              onChanged: (v) {
                if (v != null) {
                  controller.setTheme(theme.copyWith(bodyFont: v));
                }
              },
            ),
          ],
        ),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(top: 4, bottom: 8),
          leading: const Icon(Icons.animation_outlined, size: 20),
          title: const Text('Atmosfera e movimento'),
          subtitle: const Text('Fundo, ritmo e foco'),
          children: [
            Text('Intensidade: ${theme.motion.toStringAsFixed(1)}'),
            Slider(
              value: theme.motion.clamp(0.4, 1.4),
              min: 0.4,
              max: 1.4,
              onChanged: (v) => controller.setTheme(theme.copyWith(motion: v)),
            ),
            DropdownButtonFormField<BackgroundStyle>(
              key: ValueKey(theme.background),
              initialValue: theme.background,
              decoration: const InputDecoration(labelText: 'Fundo'),
              items: [
                for (final item in BackgroundStyle.values)
                  DropdownMenuItem(value: item, child: Text(item.label)),
              ],
              onChanged: (v) {
                if (v != null) {
                  controller.setTheme(theme.copyWith(background: v));
                }
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<MotionProfile>(
              key: ValueKey(theme.motionProfile),
              initialValue: theme.motionProfile,
              decoration: const InputDecoration(labelText: 'Ritmo'),
              items: [
                for (final item in MotionProfile.values)
                  DropdownMenuItem(value: item, child: Text(item.label)),
              ],
              onChanged: (v) {
                if (v != null) {
                  controller.setTheme(theme.copyWith(motionProfile: v));
                }
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Foco entre seções'),
              value: theme.sectionFocus,
              onChanged: (v) =>
                  controller.setTheme(theme.copyWith(sectionFocus: v)),
            ),
          ],
        ),
        if (theme.logoMediaId case final String id
            when controller.mediaAsset(id) != null) ...[
          const SizedBox(height: 12),
          Text('Paleta', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            children: [
              for (final harmony in PaletteHarmony.values)
                ActionChip(
                  label: Text(harmony.label),
                  onPressed: () => _applyHarmony(
                    context,
                    theme,
                    controller.mediaAsset(id)!,
                    harmony,
                  ),
                ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        _MediaButton(
          label: theme.logoMediaId == null ? 'Logo' : 'Logo',
          onGallery: () async {
            final id = await controller.pickAndStoreMedia();
            if (id != null) {
              controller.setTheme(theme.copyWith(logoMediaId: id));
            }
          },
          onFiles: () async {
            final id = await controller.pickAndStoreMedia(fromFiles: true);
            if (id != null) {
              controller.setTheme(theme.copyWith(logoMediaId: id));
            }
          },
          onClear: theme.logoMediaId == null
              ? null
              : () => controller.setTheme(theme.copyWith(clearLogo: true)),
        ),
      ],
    );
  }

  _PageRhythm _rhythmOf(PageTheme theme) {
    if (theme.density == Density.compact) return _PageRhythm.compact;
    if (theme.density == Density.generous ||
        theme.typeScale == TypeScale.monumental) {
      return _PageRhythm.cinematic;
    }
    return _PageRhythm.balanced;
  }

  Widget _themeColorField({
    required PageTheme theme,
    required String? value,
    required String label,
    required String fallback,
    required PageTheme Function(String? value, bool clear) set,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        key: ValueKey('$label-${theme.preset.name}'),
        initialValue: value ?? '',
        decoration: InputDecoration(labelText: label, hintText: fallback),
        onChanged: (raw) {
          final color = raw.trim();
          controller.setTheme(set(color.isEmpty ? null : color, color.isEmpty));
        },
      ),
    );
  }

  Future<void> _applyHarmony(
    BuildContext context,
    PageTheme theme,
    MediaAsset asset,
    PaletteHarmony harmony,
  ) async {
    final hasCustomPalette = [
      theme.accentOverride,
      theme.secondaryOverride,
      theme.bgOverride,
      theme.surfaceOverride,
      theme.textOverride,
      theme.mutedOverride,
    ].any((color) => color != null);
    if (hasCustomPalette) {
      final replace = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Criar paleta a partir da marca?'),
          content: const Text(
            'As cores personalizadas atuais serão substituídas.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Criar paleta'),
            ),
          ],
        ),
      );
      if (replace != true) return;
    }
    controller.setTheme(theme.harmonizedWith(asset, harmony));
  }
}

class _SectionFields extends StatelessWidget {
  const _SectionFields({required this.controller, required this.section});

  final EditorController controller;
  final PageSection section;

  void _set(String key, dynamic value) {
    controller.updateSection(section.withProp(key, value));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (section.type.variants.isNotEmpty) _variantPicker(),
        _chrome(),
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 10),
            child: Text(
              'Conteúdo',
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
        ),
        ...switch (section.type) {
          SectionType.cinematicHero => [
            _text('kicker', 'Kicker'),
            _text('headline', 'Título', maxLines: 3),
            _text('logoAlt', 'Nome da marca'),
            _text('subhead', 'Texto', maxLines: 4, rich: true),
            _text('ctaLabel', 'Botão'),
            _destField('buttonHref'),
            _slider('overlay', 'Overlay', 0, 0.8),
            _choice('place', 'Âncora', const [
              ('end', 'Baixo'),
              ('center', 'Centro'),
              ('start', 'Topo'),
            ]),
            _choice('fit', 'Encaixe', const [
              ('cover', 'Preencher'),
              ('contain', 'Conter'),
            ]),
            _frameChoice(),
            _mediaField('mediaId', 'Imagem'),
            _motionFields(
              includeKen: true,
              includeParallax: true,
              includeMedia: true,
            ),
          ],
          SectionType.statement => [
            _text('text', 'Frase', maxLines: 4, rich: true),
            _motionFields(fallback: 'words'),
          ],
          SectionType.mediaSplit => [
            _text('kicker', 'Kicker'),
            _text('headline', 'Título', maxLines: 3),
            _text('body', 'Texto', maxLines: 6, rich: true),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Mídia à direita'),
              value: section.flag('mediaOnRight', true),
              onChanged: (v) => _set('mediaOnRight', v),
            ),
            _choice('fit', 'Encaixe', const [
              ('cover', 'Preencher'),
              ('contain', 'Conter'),
            ]),
            _frameChoice(),
            _text('ctaLabel', 'Botão'),
            _destField('buttonHref'),
            _mediaField('mediaId', 'Imagem'),
            _motionFields(includeParallax: true, includeMedia: true),
          ],
          SectionType.stickyFeature => [
            _text('kicker', 'Kicker'),
            _text('headline', 'Título', maxLines: 3),
            _text('body', 'Texto', maxLines: 5, rich: true),
            _text('ctaLabel', 'Botão'),
            _destField('buttonHref'),
            _frameChoice(),
            _itemList(
              captionKey: 'body',
              captionLabel: 'Texto',
              valueKey: 'headline',
              valueLabel: 'Título',
              extraKey: 'caption',
              extraLabel: 'Legenda da imagem',
              withMedia: true,
              addLabel: 'Capítulo',
            ),
            _motionFields(includeMedia: true),
          ],
          SectionType.gallery => [
            _text('kicker', 'Kicker'),
            _text('headline', 'Título'),
            _choice('layout', 'Grade', const [
              ('grid', 'Grade'),
              ('filmstrip', 'Faixa'),
            ]),
            _frameChoice(),
            _itemList(captionKey: 'caption', withMedia: true, addLabel: 'Item'),
            _motionFields(includeMedia: true),
          ],
          SectionType.stats => [
            _text('kicker', 'Kicker'),
            _itemList(
              captionKey: 'label',
              valueKey: 'value',
              withMedia: false,
              addLabel: 'Item',
            ),
            _motionFields(),
          ],
          SectionType.quote => [
            _text('quote', 'Citação', maxLines: 5, rich: true),
            _text('attribution', 'Nome'),
            _text('role', 'Papel'),
            _motionFields(),
          ],
          SectionType.logoGrid => [
            _text('kicker', 'Kicker'),
            _text('headline', 'Título'),
            _itemList(
              captionKey: 'label',
              withMedia: true,
              withHref: true,
              addLabel: 'Item',
            ),
            _motionFields(includeMedia: true),
          ],
          SectionType.ctaClose => [
            _text('kicker', 'Kicker'),
            _text('headline', 'Título', maxLines: 3),
            _text('body', 'Texto', maxLines: 4, rich: true),
            _text('buttonLabel', 'Botão'),
            _destField('buttonHref'),
            _motionFields(),
          ],
          SectionType.fullBleed => [
            _text('caption', 'Legenda'),
            _choice('fit', 'Encaixe', const [
              ('cover', 'Preencher'),
              ('contain', 'Conter'),
            ]),
            _frameChoice(),
            _mediaField('mediaId', 'Imagem'),
            _motionFields(includeKen: true, includeMedia: true),
          ],
          SectionType.columns => [
            _text('kicker', 'Kicker'),
            _itemList(
              captionKey: 'body',
              valueKey: 'headline',
              withMedia: false,
              withHref: true,
              withLinkLabel: true,
              addLabel: 'Coluna',
            ),
            _motionFields(),
          ],
          SectionType.rule => [_text('label', 'Marca')],
          SectionType.captionBand => [
            _text('text', 'Texto', maxLines: 3, rich: true),
            _mediaField('mediaId', 'Imagem'),
          ],
        },
      ],
    );
  }

  Widget _variantPicker() {
    final variants = section.type.variants;
    final current = section.str('variant', variants.first.$1);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (var i = 0; i < variants.length; i++)
            Builder(
              builder: (context) {
                final item = variants[i];
                final selected = current == item.$1;
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _set('variant', item.$1),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 72,
                    height: 64,
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: selected
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Theme.of(context).colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selected
                            ? Theme.of(context).colorScheme.primary
                            : Colors.white10,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(_variantIcon(i), size: 17),
                        Text(
                          item.$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  IconData _variantIcon(int i) => const [
    Icons.crop_16_9,
    Icons.view_sidebar_outlined,
    Icons.auto_awesome_mosaic_outlined,
    Icons.notes_outlined,
  ][i % 4];

  Widget _chrome() {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(top: 4),
      leading: const Icon(Icons.dashboard_customize_outlined, size: 20),
      title: const Text('Composição'),
      children: [
        _choice('align', 'Alinhamento', const [
          ('left', 'Esq.'),
          ('center', 'Centro'),
        ]),
        _choice('tone', 'Fundo', const [
          ('base', 'Página'),
          ('invert', 'Invertido'),
          ('wash', 'Lavado'),
        ]),
        _choice('width', 'Largura', const [
          ('narrow', 'Fina'),
          ('regular', 'Média'),
          ('wide', 'Larga'),
        ]),
        _choice('height', 'Altura', const [
          ('compact', 'Compacta'),
          ('natural', 'Natural'),
          ('screen', 'Tela inteira'),
        ]),
        _choice('bridge', 'Ponte entre seções', const [
          ('none', 'Nenhuma'),
          ('orbit', 'Órbita'),
          ('ring', 'Anel / pneu'),
          ('beam', 'Feixe'),
          ('word', 'Palavra'),
          ('card', 'Placa'),
          ('media', 'Mídia flutuante'),
        ]),
        if (section.str('bridge', 'none') != 'none') ...[
          _choice('bridgeSide', 'Posição da ponte', const [
            ('left', 'Esquerda'),
            ('center', 'Centro'),
            ('right', 'Direita'),
          ]),
          _text('bridgeLabel', 'Texto da ponte'),
          _slider('bridgeScale', 'Escala da ponte', 0.6, 1.5, fallback: 1),
          if (section.str('bridge') == 'media') _bridgeMediaField(),
        ],
      ],
    );
  }

  Widget _bridgeMediaField() {
    final current = section.str('bridgeMediaId');
    Future<void> pick(bool files) async {
      final id = await controller.pickAndStoreMedia(fromFiles: files);
      if (id != null) _set('bridgeMediaId', id);
    }

    return _MediaButton(
      label: current.isEmpty ? 'Imagem da ponte' : 'Trocar ponte',
      onGallery: () => pick(false),
      onFiles: () => pick(true),
      onClear: current.isEmpty ? null : () => _set('bridgeMediaId', null),
    );
  }

  Widget _frameChoice() {
    return _choice('frame', 'Quadro', const [
      ('auto', 'Auto'),
      ('screen', 'Tela'),
      ('photo', 'Foto'),
      ('wide', 'Larga'),
      ('tall', 'Alta'),
      ('logo', 'Marca'),
    ]);
  }

  Widget _choice(String key, String label, List<(String, String)> options) {
    final current = section.str(key, options.first.$1);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        key: ValueKey('${section.id}-$key'),
        initialValue: options.any((e) => e.$1 == current)
            ? current
            : options.first.$1,
        decoration: InputDecoration(labelText: label),
        items: [
          for (final o in options)
            DropdownMenuItem(value: o.$1, child: Text(o.$2)),
        ],
        onChanged: (v) => _set(key, v ?? options.first.$1),
      ),
    );
  }

  Widget _motionFields({
    String fallback = 'up',
    bool includeKen = false,
    bool includeParallax = false,
    bool includeMedia = false,
  }) {
    const reveals = [
      ('up', 'Sobe'),
      ('rise', 'Sobe longe'),
      ('in', 'Fade'),
      ('left', 'Esq.'),
      ('right', 'Dir.'),
      ('scale', 'Escala'),
      ('clip', 'Clip'),
      ('blur', 'Blur'),
      ('rotate', 'Giro'),
      ('swing', 'Balanço'),
      ('mask', 'Máscara'),
      ('depth', 'Profundidade'),
      ('fold', 'Dobra'),
      ('wipe', 'Cortina'),
      ('words', 'Palavras'),
      ('none', 'Nenhuma'),
    ];
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(top: 6),
      leading: const Icon(Icons.animation_outlined, size: 20),
      title: const Text('Movimento'),
      children: [
        DropdownButtonFormField<String>(
          key: ValueKey('${section.id}-reveal'),
          initialValue: section.str('reveal', fallback),
          decoration: const InputDecoration(labelText: 'Entrada'),
          items: [
            for (final r in reveals)
              DropdownMenuItem(value: r.$1, child: Text(r.$2)),
          ],
          onChanged: (v) => _set('reveal', v ?? fallback),
        ),
        const SizedBox(height: 12),
        _choice('transition', 'Transição', const [
          ('blend', 'Suave'),
          ('glow', 'Luz'),
          ('sweep', 'Varredura'),
          ('ripple', 'Ondas'),
          ('curtain', 'Cortina'),
          ('spotlight', 'Holofote'),
          ('prism', 'Prisma'),
          ('tread', 'Rastro'),
          ('cycle', 'Ciclo / pneu'),
        ]),
        if (includeMedia) ...[
          _choice('mediaMotion', 'Mídia', const [
            ('still', 'Fixa'),
            ('float', 'Flutua'),
            ('drift', 'Deriva'),
            ('tilt', 'Inclina'),
            ('pulse', 'Pulsa'),
            ('breathe', 'Respira'),
            ('pan', 'Panorâmica'),
            ('sheen', 'Reflexo'),
            ('focus', 'Foco progressivo'),
            ('glide', 'Desliza no scroll'),
            ('roll', 'Gira no scroll'),
            ('spin', 'Giro contínuo'),
          ]),
        ],
        if (includeKen) ...[
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            key: ValueKey('${section.id}-ken'),
            initialValue: section.str('kenBurns', 'slow'),
            decoration: const InputDecoration(labelText: 'Ken Burns'),
            items: const [
              DropdownMenuItem(value: 'off', child: Text('Desligado')),
              DropdownMenuItem(value: 'slow', child: Text('Lento')),
              DropdownMenuItem(value: 'brisk', child: Text('Rápido')),
            ],
            onChanged: (v) => _set('kenBurns', v ?? 'slow'),
          ),
        ],
        if (includeParallax) _slider('parallax', 'Parallax', 0, 0.35),
      ],
    );
  }

  String _sectionLabel(PageSection s) {
    for (final key in ['headline', 'kicker', 'text', 'quote', 'label']) {
      final v = s.str(key).trim();
      if (v.isEmpty) continue;
      final one = v.split('\n').first;
      return one.length > 28 ? '${one.substring(0, 28)}…' : one;
    }
    return s.type.label;
  }

  Widget _destField(String key, {String label = 'Destino'}) {
    return _destControl(
      fieldKey: '${section.id}-$key',
      current: section.str(key),
      label: label,
      onChanged: (v) => _set(key, v),
    );
  }

  Widget _destControl({
    required String fieldKey,
    required String current,
    required String label,
    required ValueChanged<String> onChanged,
  }) {
    final hrefs = {for (final s in controller.project.sections) '#${s.id}'};
    final selected = hrefs.contains(current)
        ? current
        : (current.isEmpty ? '' : '__url__');
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            key: ValueKey('$fieldKey-$selected'),
            initialValue: selected,
            decoration: InputDecoration(labelText: label),
            items: [
              const DropdownMenuItem(value: '', child: Text('—')),
              for (final s in controller.project.sections)
                DropdownMenuItem(
                  value: '#${s.id}',
                  child: Text(_sectionLabel(s)),
                ),
              const DropdownMenuItem(value: '__url__', child: Text('URL')),
            ],
            onChanged: (v) {
              if (v == null || v.isEmpty) {
                onChanged('');
              } else if (v == '__url__') {
                if (current.startsWith('http') ||
                    current.startsWith('mailto:') ||
                    current.startsWith('tel:')) {
                  return;
                }
                onChanged('https://');
              } else {
                onChanged(v);
              }
            },
          ),
          if (selected == '__url__') ...[
            const SizedBox(height: 12),
            TextFormField(
              key: ValueKey('$fieldKey-url'),
              initialValue: current,
              decoration: const InputDecoration(labelText: 'URL'),
              onChanged: onChanged,
            ),
          ],
        ],
      ),
    );
  }

  Widget _text(
    String key,
    String label, {
    int maxLines = 1,
    bool rich = false,
  }) {
    if (rich) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: _RichTextField(
          key: ValueKey('${section.id}-$key'),
          initialValue: section.str(key),
          label: label,
          maxLines: maxLines,
          destinations: [
            for (final target in controller.project.sections)
              ('#${target.id}', _sectionLabel(target)),
          ],
          onChanged: (value) => _set(key, value),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        key: ValueKey('${section.id}-$key'),
        initialValue: section.str(key),
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label),
        onChanged: (v) => _set(key, v),
      ),
    );
  }

  Widget _slider(
    String key,
    String label,
    double min,
    double max, {
    double fallback = 0,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('$label: ${section.numValue(key, fallback).toStringAsFixed(2)}'),
        Slider(
          value: section.numValue(key, fallback).clamp(min, max),
          min: min,
          max: max,
          onChanged: (v) => _set(key, v),
        ),
      ],
    );
  }

  Widget _mediaField(String key, String label) {
    final current = section.str(key);
    final asset = controller.mediaAsset(current);
    Future<void> pick(bool files) async {
      final id = await controller.pickAndStoreMedia(fromFiles: files);
      if (id == null) return;
      final picked = controller.mediaAsset(id);
      var next = section.withProp(key, id);
      if (picked != null) {
        final frame = switch (picked.role) {
          MediaRole.logo => 'logo',
          MediaRole.screen => 'screen',
          MediaRole.product => 'screen',
          MediaRole.ambient => 'wide',
          MediaRole.photo => 'auto',
        };
        next = next
            .withProp('frame', frame)
            .withProp(
              'fit',
              picked.role == MediaRole.photo ? 'cover' : 'contain',
            )
            .withProp('focalX', picked.focalX)
            .withProp('focalY', picked.focalY);
      }
      controller.updateSection(next);
    }

    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(top: 6, bottom: 8),
      leading: const Icon(Icons.image_outlined, size: 20),
      title: Text(current.isEmpty ? 'Adicionar mídia' : 'Mídia'),
      initiallyExpanded: current.isEmpty,
      children: [
        if (current.isNotEmpty)
          FutureBuilder(
            future: controller.mediaFile(current),
            builder: (context, snapshot) {
              final file = snapshot.data;
              if (file == null) return const SizedBox.shrink();
              return ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: (asset?.aspectRatio ?? 1).clamp(0.65, 2.1),
                  child: Image.file(file, fit: BoxFit.contain),
                ),
              );
            },
          ),
        if (asset != null) ...[
          const SizedBox(height: 10),
          DropdownButtonFormField<MediaRole>(
            key: ValueKey('${asset.id}-${asset.role.name}'),
            initialValue: asset.role,
            decoration: const InputDecoration(labelText: 'Papel'),
            items: [
              for (final role in MediaRole.values)
                DropdownMenuItem(value: role, child: Text(role.label)),
            ],
            onChanged: (role) {
              if (role != null) {
                controller.updateMediaAsset(asset.copyWith(role: role));
              }
            },
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            children: [
              for (final color in asset.palette.take(5))
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: _hexColor(color),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white24),
                  ),
                ),
            ],
          ),
          _slider('focalX', 'Foco X', 0, 1),
          _slider('focalY', 'Foco Y', 0, 1),
          _slider('focalMobileX', 'Foco X no celular', 0, 1, fallback: 0.5),
          _slider('focalMobileY', 'Foco retrato', 0, 1),
        ],
        _MediaButton(
          label: current.isEmpty ? label : 'Trocar',
          onGallery: () => pick(false),
          onFiles: () => pick(true),
          onClear: current.isEmpty ? null : () => _set(key, null),
        ),
      ],
    );
  }

  Color _hexColor(String value) {
    final clean = value.replaceFirst('#', '');
    return Color(int.parse('FF$clean', radix: 16));
  }

  Widget _itemList({
    required String captionKey,
    String captionLabel = 'Texto',
    String? valueKey,
    String valueLabel = 'Valor',
    String? extraKey,
    String extraLabel = 'Detalhe',
    required bool withMedia,
    bool withHref = false,
    bool withLinkLabel = false,
    required String addLabel,
  }) {
    final items = [...section.items('items')];
    void useMedia(int index, String id) {
      final asset = controller.mediaAsset(id);
      final next = <String, dynamic>{...items[index], 'mediaId': id};
      if (asset != null) {
        next['frame'] = switch (asset.role) {
          MediaRole.logo => 'logo',
          MediaRole.screen || MediaRole.product => 'screen',
          MediaRole.ambient => 'wide',
          MediaRole.photo => 'auto',
        };
        next['focalX'] = asset.focalX;
        next['focalY'] = asset.focalY;
      }
      items[index] = next;
      _set('items', items);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        for (var i = 0; i < items.length; i++) ...[
          Card(
            child: ExpansionTile(
              key: ValueKey('${section.id}-item-$i'),
              title: Text(
                _itemTitle(items[i], i, [valueKey, extraKey, captionKey]),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: withMedia
                  ? const Text('Conteúdo e mídia')
                  : const Text('Conteúdo'),
              childrenPadding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
              children: [
                if (valueKey != null)
                  TextFormField(
                    key: ValueKey('${section.id}-v-$i'),
                    initialValue: '${items[i][valueKey] ?? ''}',
                    decoration: InputDecoration(labelText: valueLabel),
                    onChanged: (v) {
                      items[i] = {...items[i], valueKey: v};
                      _set('items', items);
                    },
                  ),
                TextFormField(
                  key: ValueKey('${section.id}-c-$i'),
                  initialValue: '${items[i][captionKey] ?? ''}',
                  decoration: InputDecoration(labelText: captionLabel),
                  onChanged: (v) {
                    items[i] = {...items[i], captionKey: v};
                    _set('items', items);
                  },
                ),
                if (extraKey != null)
                  TextFormField(
                    key: ValueKey('${section.id}-extra-$i'),
                    initialValue: '${items[i][extraKey] ?? ''}',
                    decoration: InputDecoration(labelText: extraLabel),
                    onChanged: (v) {
                      items[i] = {...items[i], extraKey: v};
                      _set('items', items);
                    },
                  ),
                if (withHref)
                  _destControl(
                    fieldKey: '${section.id}-h-$i',
                    current: '${items[i]['href'] ?? ''}',
                    label: 'Destino',
                    onChanged: (v) {
                      items[i] = {...items[i], 'href': v};
                      _set('items', items);
                    },
                  ),
                if (withLinkLabel)
                  TextFormField(
                    key: ValueKey('${section.id}-link-label-$i'),
                    initialValue: '${items[i]['linkLabel'] ?? ''}',
                    decoration: const InputDecoration(
                      labelText: 'Texto do link',
                      hintText: 'Abrir',
                    ),
                    onChanged: (v) {
                      items[i] = {...items[i], 'linkLabel': v};
                      _set('items', items);
                    },
                  ),
                if (withMedia) ...[
                  if (items[i]['mediaId'] case final String id
                      when id.isNotEmpty)
                    FutureBuilder(
                      future: controller.mediaFile(id),
                      builder: (context, snapshot) => snapshot.data == null
                          ? const SizedBox.shrink()
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: SizedBox(
                                height: 100,
                                child: Image.file(
                                  snapshot.data!,
                                  width: double.infinity,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                    ),
                  DropdownButtonFormField<String>(
                    key: ValueKey(
                      '${section.id}-frame-$i-${items[i]['frame']}',
                    ),
                    initialValue:
                        '${items[i]['frame'] ?? section.str('frame', 'auto')}',
                    decoration: const InputDecoration(labelText: 'Quadro'),
                    items: const [
                      DropdownMenuItem(value: 'auto', child: Text('Auto')),
                      DropdownMenuItem(value: 'screen', child: Text('Tela')),
                      DropdownMenuItem(value: 'photo', child: Text('Foto')),
                      DropdownMenuItem(value: 'wide', child: Text('Larga')),
                      DropdownMenuItem(value: 'tall', child: Text('Alta')),
                      DropdownMenuItem(value: 'logo', child: Text('Marca')),
                    ],
                    onChanged: (v) {
                      items[i] = {...items[i], 'frame': v ?? 'auto'};
                      _set('items', items);
                    },
                  ),
                  Text(
                    'Foco X: ${((items[i]['focalX'] as num?) ?? 0.5).toStringAsFixed(2)}',
                  ),
                  Slider(
                    value: ((items[i]['focalX'] as num?)?.toDouble() ?? 0.5)
                        .clamp(0, 1),
                    onChanged: (v) {
                      items[i] = {...items[i], 'focalX': v};
                      _set('items', items);
                    },
                  ),
                  Text(
                    'Foco X no celular: ${((items[i]['focalMobileX'] as num?) ?? (items[i]['focalX'] as num?) ?? 0.5).toStringAsFixed(2)}',
                  ),
                  Slider(
                    value:
                        ((items[i]['focalMobileX'] as num?)?.toDouble() ??
                                (items[i]['focalX'] as num?)?.toDouble() ??
                                0.5)
                            .clamp(0, 1),
                    onChanged: (v) {
                      items[i] = {...items[i], 'focalMobileX': v};
                      _set('items', items);
                    },
                  ),
                  Text(
                    'Foco Y: ${((items[i]['focalY'] as num?) ?? 0.5).toStringAsFixed(2)}',
                  ),
                  Slider(
                    value: ((items[i]['focalY'] as num?)?.toDouble() ?? 0.5)
                        .clamp(0, 1),
                    onChanged: (v) {
                      items[i] = {...items[i], 'focalY': v};
                      _set('items', items);
                    },
                  ),
                  Text(
                    'Foco retrato: ${((items[i]['focalMobileY'] as num?) ?? (items[i]['focalY'] as num?) ?? 0.5).toStringAsFixed(2)}',
                  ),
                  Slider(
                    value:
                        ((items[i]['focalMobileY'] as num?)?.toDouble() ??
                                (items[i]['focalY'] as num?)?.toDouble() ??
                                0.5)
                            .clamp(0, 1),
                    onChanged: (v) {
                      items[i] = {...items[i], 'focalMobileY': v};
                      _set('items', items);
                    },
                  ),
                  _MediaButton(
                    label: items[i]['mediaId'] == null ? 'Imagem' : 'Trocar',
                    onGallery: () async {
                      final id = await controller.pickAndStoreMedia();
                      if (id == null) return;
                      useMedia(i, id);
                    },
                    onFiles: () async {
                      final id = await controller.pickAndStoreMedia(
                        fromFiles: true,
                      );
                      if (id == null) return;
                      useMedia(i, id);
                    },
                    onClear: items[i]['mediaId'] == null
                        ? null
                        : () {
                            items[i] = {...items[i]}..remove('mediaId');
                            _set('items', items);
                          },
                  ),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      tooltip: 'Mover para cima',
                      onPressed: i == 0
                          ? null
                          : () {
                              final item = items.removeAt(i);
                              items.insert(i - 1, item);
                              _set('items', items);
                            },
                      icon: const Icon(Icons.arrow_upward),
                    ),
                    IconButton(
                      tooltip: 'Mover para baixo',
                      onPressed: i == items.length - 1
                          ? null
                          : () {
                              final item = items.removeAt(i);
                              items.insert(i + 1, item);
                              _set('items', items);
                            },
                      icon: const Icon(Icons.arrow_downward),
                    ),
                    TextButton(
                      onPressed: items.length <= 1
                          ? null
                          : () {
                              items.removeAt(i);
                              _set('items', items);
                            },
                      child: const Text('Remover'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        OutlinedButton(
          onPressed: () {
            final next = <String, dynamic>{captionKey: ''};
            if (valueKey != null) next[valueKey] = '';
            _set('items', [...items, next]);
          },
          child: Text(addLabel),
        ),
      ],
    );
  }

  String _itemTitle(Map<String, dynamic> item, int index, List<String?> keys) {
    for (final key in keys) {
      if (key == null) continue;
      final value = '${item[key] ?? ''}'.trim();
      if (value.isNotEmpty) return value;
    }
    return 'Item ${index + 1}';
  }
}

class _RichTextField extends StatefulWidget {
  const _RichTextField({
    super.key,
    required this.initialValue,
    required this.label,
    required this.maxLines,
    required this.destinations,
    required this.onChanged,
  });

  final String initialValue;
  final String label;
  final int maxLines;
  final List<(String, String)> destinations;
  final ValueChanged<String> onChanged;

  @override
  State<_RichTextField> createState() => _RichTextFieldState();
}

class _RichTextFieldState extends State<_RichTextField> {
  late final TextEditingController _controller;
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant _RichTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_focus.hasFocus && widget.initialValue != _controller.text) {
      _controller.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _insertLink() async {
    final label = TextEditingController();
    final url = TextEditingController(text: 'https://');
    var destination = widget.destinations.isEmpty
        ? '__url__'
        : widget.destinations.first.$1;
    final result = await showModalBottomSheet<MapEntry<String, String>>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            0,
            20,
            20 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Inserir link no texto',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: label,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Texto do link'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: destination,
                decoration: const InputDecoration(labelText: 'Destino'),
                items: [
                  for (final item in widget.destinations)
                    DropdownMenuItem(value: item.$1, child: Text(item.$2)),
                  const DropdownMenuItem(
                    value: '__url__',
                    child: Text('Site, e-mail ou telefone'),
                  ),
                ],
                onChanged: (value) =>
                    setSheetState(() => destination = value ?? destination),
              ),
              if (destination == '__url__') ...[
                const SizedBox(height: 12),
                TextField(
                  controller: url,
                  decoration: const InputDecoration(
                    labelText: 'URL',
                    hintText: 'https://',
                  ),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  final text = label.text.trim();
                  final href = destination == '__url__'
                      ? url.text.trim()
                      : destination;
                  if (text.isEmpty || href.isEmpty) return;
                  Navigator.pop(context, MapEntry(text, href));
                },
                child: const Text('Inserir'),
              ),
            ],
          ),
        ),
      ),
    );
    label.dispose();
    url.dispose();
    if (result == null || !mounted) return;
    final selection = _controller.selection;
    final start = selection.isValid ? selection.start : _controller.text.length;
    final end = selection.isValid ? selection.end : _controller.text.length;
    final link = '[${result.key}](${result.value})';
    final next = _controller.text.replaceRange(start, end, link);
    _controller.value = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: start + link.length),
    );
    widget.onChanged(next);
    _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      focusNode: _focus,
      maxLines: widget.maxLines,
      decoration: InputDecoration(
        labelText: widget.label,
        helperText: 'Selecione o ponto e toque no link',
        suffixIcon: IconButton(
          tooltip: 'Inserir link',
          onPressed: _insertLink,
          icon: const Icon(Icons.add_link),
        ),
      ),
      onChanged: widget.onChanged,
    );
  }
}

class _MediaButton extends StatelessWidget {
  const _MediaButton({
    required this.label,
    required this.onGallery,
    required this.onFiles,
    this.onClear,
  });

  final String label;
  final Future<void> Function() onGallery;
  final Future<void> Function() onFiles;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          FilledButton.tonal(onPressed: onGallery, child: Text(label)),
          TextButton(onPressed: onFiles, child: const Text('Arquivo')),
          if (onClear != null)
            TextButton(onPressed: onClear, child: const Text('Limpar')),
        ],
      ),
    );
  }
}
