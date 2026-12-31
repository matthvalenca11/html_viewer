import 'package:flutter/material.dart';

import '../models/section.dart';

Future<SectionType?> showSectionPalette(BuildContext context) {
  return showModalBottomSheet<SectionType>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) {
      return SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.72,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Adicionar depois da seção atual',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Escolha pela função que esta parte terá na história.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: MediaQuery.sizeOf(context).width >= 700
                          ? 4
                          : 2,
                      childAspectRatio: 1.55,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                    ),
                    itemCount: SectionType.values.length,
                    itemBuilder: (context, i) {
                      final type = SectionType.values[i];
                      return InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => Navigator.of(context).pop(type),
                        child: Ink(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white12),
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Icon(_icon(type), size: 22),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(type.label),
                                    const SizedBox(height: 3),
                                    Text(
                                      _description(type),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

String _description(SectionType type) => switch (type) {
  SectionType.cinematicHero => 'Abertura com marca, foto ou produto',
  SectionType.statement => 'Uma mensagem curta de alto impacto',
  SectionType.mediaSplit => 'Texto e imagem lado a lado',
  SectionType.stickyFeature => 'História em capítulos com mídia',
  SectionType.gallery => 'Coleção visual em grade ou faixa',
  SectionType.stats => 'Indicadores e números em destaque',
  SectionType.quote => 'Depoimento ou citação editorial',
  SectionType.logoGrid => 'Marcas, parceiros e apoiadores',
  SectionType.ctaClose => 'Encerramento com chamada para ação',
  SectionType.fullBleed => 'Imagem ocupando toda a tela',
  SectionType.columns => 'Argumentos ou benefícios em colunas',
  SectionType.rule => 'Divisor breve entre capítulos',
  SectionType.captionBand => 'Faixa compacta para contexto',
};

IconData _icon(SectionType type) => switch (type) {
  SectionType.cinematicHero => Icons.crop_16_9,
  SectionType.statement => Icons.format_quote,
  SectionType.mediaSplit => Icons.view_sidebar_outlined,
  SectionType.stickyFeature => Icons.view_day_outlined,
  SectionType.gallery => Icons.grid_view_outlined,
  SectionType.stats => Icons.data_exploration_outlined,
  SectionType.quote => Icons.format_quote_outlined,
  SectionType.logoGrid => Icons.join_inner_outlined,
  SectionType.ctaClose => Icons.arrow_forward,
  SectionType.fullBleed => Icons.fullscreen,
  SectionType.columns => Icons.view_column_outlined,
  SectionType.rule => Icons.horizontal_rule,
  SectionType.captionBand => Icons.view_stream_outlined,
};
