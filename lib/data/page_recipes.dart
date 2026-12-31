import '../models/project.dart';

enum PageRecipe {
  launch,
  institutional,
  portfolio,
  editorial;

  String get label => switch (this) {
    PageRecipe.launch => 'Lançamento',
    PageRecipe.institutional => 'Institucional',
    PageRecipe.portfolio => 'Portfólio',
    PageRecipe.editorial => 'Editorial',
  };

  String get mark => switch (this) {
    PageRecipe.launch => '01',
    PageRecipe.institutional => '02',
    PageRecipe.portfolio => '03',
    PageRecipe.editorial => '04',
  };

  String get description => switch (this) {
    PageRecipe.launch => 'Apresente um produto e conduza até a ação.',
    PageRecipe.institutional => 'Conte propósito, atuação e rede.',
    PageRecipe.portfolio => 'Dê prioridade às imagens e aos projetos.',
    PageRecipe.editorial => 'Construa uma narrativa em capítulos.',
  };
}

PageSection _section(SectionType type, Map<String, dynamic> props) =>
    PageSection(
      id: Project.newId(),
      type: type,
      props: {...PageSection.defaultProps(type), ...props},
    );

Project projectFromRecipe(PageRecipe recipe) {
  final sections = switch (recipe) {
    PageRecipe.launch => [
      _section(SectionType.cinematicHero, {
        'variant': 'product',
        'kicker': 'Novo',
        'headline': 'Feito para mudar o ritmo.',
        'subhead': 'Uma história clara, do primeiro olhar ao próximo passo.',
        'ctaLabel': 'Descobrir',
        'reveal': 'up',
      }),
      _section(SectionType.statement, {
        'text': 'Uma ideia forte merece espaço.',
        'reveal': 'words',
      }),
      _section(SectionType.mediaSplit, {
        'variant': 'product',
        'kicker': 'Detalhe',
        'headline': 'Forma e função.',
        'body': 'Mostre o que torna o produto singular.',
        'frame': 'screen',
      }),
      _section(SectionType.stickyFeature, {
        'variant': 'chapters',
        'kicker': 'Em camadas',
        'headline': 'Cada gesto tem uma razão.',
        'body': 'Construa a descoberta em capítulos.',
      }),
      _section(SectionType.stats, {'kicker': 'Impacto'}),
      _section(SectionType.ctaClose, {
        'variant': 'manifesto',
        'headline': 'Pronto para o próximo capítulo?',
        'buttonLabel': 'Começar',
      }),
    ],
    PageRecipe.institutional => [
      _section(SectionType.cinematicHero, {
        'variant': 'brand',
        'kicker': 'Instituição',
        'headline': 'Propósito em movimento.',
        'subhead': 'Quem somos, o que fazemos e por que importa.',
      }),
      _section(SectionType.statement, {'text': 'Clareza para transformar.'}),
      _section(SectionType.columns, {'kicker': 'Fundamentos'}),
      _section(SectionType.mediaSplit, {
        'variant': 'editorial',
        'kicker': 'Atuação',
        'headline': 'Presença que gera valor.',
        'body': 'Conte a trajetória com evidência e humanidade.',
      }),
      _section(SectionType.logoGrid, {'kicker': 'Rede', 'headline': 'Juntos'}),
      _section(SectionType.ctaClose, {
        'variant': 'contact',
        'headline': 'Vamos conversar.',
        'buttonLabel': 'Contato',
      }),
    ],
    PageRecipe.portfolio => [
      _section(SectionType.cinematicHero, {
        'variant': 'minimal',
        'kicker': 'Portfólio',
        'headline': 'Trabalho que fala.',
        'subhead': 'Uma seleção direta, visual e memorável.',
      }),
      _section(SectionType.gallery, {
        'variant': 'mosaic',
        'kicker': 'Selecionados',
        'headline': 'Projetos',
        'layout': 'grid',
      }),
      _section(SectionType.fullBleed, {'kenBurns': 'slow'}),
      _section(SectionType.mediaSplit, {
        'variant': 'asymmetric',
        'kicker': 'Processo',
        'headline': 'Da intenção ao detalhe.',
        'body': 'Mostre como cada decisão constrói o resultado.',
      }),
      _section(SectionType.quote, {}),
      _section(SectionType.ctaClose, {
        'variant': 'brand',
        'headline': 'Faça parte do próximo.',
        'buttonLabel': 'Contato',
      }),
    ],
    PageRecipe.editorial => [
      _section(SectionType.cinematicHero, {
        'variant': 'photo',
        'kicker': 'Ensaio',
        'headline': 'Uma história para percorrer.',
        'subhead': 'Imagem, pausa e texto em ritmo editorial.',
      }),
      _section(SectionType.statement, {
        'text': 'Comece pelo que não pode ser ignorado.',
      }),
      _section(SectionType.mediaSplit, {
        'variant': 'editorial',
        'headline': 'O primeiro capítulo.',
        'body': 'Texto e imagem respiram juntos.',
        'mediaOnRight': false,
      }),
      _section(SectionType.captionBand, {'text': 'Interlúdio'}),
      _section(SectionType.gallery, {
        'variant': 'film',
        'layout': 'filmstrip',
        'headline': 'Sequência',
      }),
      _section(SectionType.quote, {}),
      _section(SectionType.ctaClose, {
        'variant': 'manifesto',
        'headline': 'A história continua.',
      }),
    ],
  };

  final preset = switch (recipe) {
    PageRecipe.launch => ThemePreset.midnight,
    PageRecipe.institutional => ThemePreset.glacier,
    PageRecipe.portfolio => ThemePreset.ink,
    PageRecipe.editorial => ThemePreset.editorial,
  };
  return Project(
    id: Project.newId(),
    title: recipe.label,
    updatedAt: DateTime.now(),
    theme: PageTheme(preset: preset),
    sections: sections,
  );
}
