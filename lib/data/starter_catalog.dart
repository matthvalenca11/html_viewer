import '../models/project.dart';

class StarterSpec {
  const StarterSpec({required this.project, required this.assets});

  final Project project;
  final Map<String, String> assets;
}

PageSection _sec(String id, SectionType type, Map<String, dynamic> props) {
  return PageSection(
    id: id,
    type: type,
    props: {...PageSection.defaultProps(type), ...props},
  );
}

const _progeniaAssets = {
  'logo.png': 'assets/starters/progenia/logo.png',
  'mensagem.jpg': 'assets/starters/progenia/mensagem.jpg',
  'dashboard.jpg': 'assets/starters/progenia/dashboard.jpg',
  'capsula-us.jpg': 'assets/starters/progenia/capsula-us.jpg',
  'capsula-tens.jpg': 'assets/starters/progenia/capsula-tens.jpg',
  'lab-us.jpg': 'assets/starters/progenia/lab-us.jpg',
  'lab-terapeutico.jpg': 'assets/starters/progenia/lab-terapeutico.jpg',
  'lab-eletro.jpg': 'assets/starters/progenia/lab-eletro.jpg',
  'rm.jpg': 'assets/starters/progenia/rm.jpg',
  'mpr.jpg': 'assets/starters/progenia/mpr.jpg',
  'tutor.jpg': 'assets/starters/progenia/tutor.jpg',
  'giimus.png': 'assets/starters/progenia/giimus.png',
  'usp.png': 'assets/starters/progenia/usp.png',
  'faepa.png': 'assets/starters/progenia/faepa.png',
  'ffclrp.png': 'assets/starters/progenia/ffclrp.png',
  'parceiro.png': 'assets/starters/progenia/parceiro.png',
  'fmrp.png': 'assets/starters/progenia/fmrp.png',
  'hcrp.png': 'assets/starters/progenia/hcrp.png',
};

const _manejoAssets = {
  'wordmark.png': 'assets/starters/manejo/wordmark.png',
  'agrobyte.png': 'assets/starters/manejo/agrobyte.png',
  'dashboard.jpg': 'assets/starters/manejo/dashboard.jpg',
  'mobile.jpg': 'assets/starters/manejo/mobile.jpg',
  'hardware.jpg': 'assets/starters/manejo/hardware.jpg',
  'dito.jpg': 'assets/starters/manejo/dito.jpg',
  'blog.jpg': 'assets/starters/manejo/blog.jpg',
};

const _polimixAssets = {
  'logo.png': 'assets/starters/polimix/logo.png',
  'hero.jpg': 'assets/starters/polimix/hero.jpg',
  'tire.png': 'assets/starters/polimix/tire.png',
  'wheel.png': 'assets/starters/polimix/wheel.png',
  'rcb.png': 'assets/starters/polimix/rcb.png',
  'tpo.png': 'assets/starters/polimix/tpo.png',
  'steel.png': 'assets/starters/polimix/steel.png',
  'plant.png': 'assets/starters/polimix/plant.png',
  'app-rubber.png': 'assets/starters/polimix/app-rubber.png',
  'app-plastics.png': 'assets/starters/polimix/app-plastics.png',
  'app-chemical.png': 'assets/starters/polimix/app-chemical.png',
  'app-steel.png': 'assets/starters/polimix/app-steel.png',
  'qr.png': 'assets/starters/polimix/qr.png',
};

List<StarterSpec> starterCatalog({DateTime? now}) {
  final stamped = now ?? DateTime.now();
  return [
    StarterSpec(project: progeniaProject(stamped), assets: _progeniaAssets),
    StarterSpec(project: manejoProject(stamped), assets: _manejoAssets),
    StarterSpec(project: polimixProject(stamped), assets: _polimixAssets),
  ];
}

Project progeniaProject([DateTime? updatedAt]) {
  return Project(
    id: 'starter-progenia',
    title: 'ProGenia',
    updatedAt: updatedAt ?? DateTime.now(),
    theme: const PageTheme(
      preset: ThemePreset.glacier,
      accentOverride: '#30b0c9',
      secondaryOverride: '#025c7a',
      bgOverride: '#e8f4f8',
      surfaceOverride: '#ffffff',
      textOverride: '#025c7a',
      mutedOverride: '#496e79',
      logoMediaId: 'logo.png',
      motion: 1.04,
      density: Density.compact,
      typeScale: TypeScale.regular,
      radius: RadiusScale.soft,
      typography: TypographyStyle.humanist,
      displayFont: FontChoice.humanist,
      bodyFont: FontChoice.humanist,
      background: BackgroundStyle.aura,
      pageWidth: PageWidth.standard,
      motionProfile: MotionProfile.cinematic,
      sectionFocus: true,
    ),
    sections: [
      _sec('pg-hero', SectionType.cinematicHero, {
        'variant': 'brand',
        'kicker': 'Formação em saúde',
        'headline': '',
        'logoAlt': 'ProGenia',
        'subhead':
            '*Aprendizado baseado em ciência e simulações para reduzir erro técnico e acelerar decisões clínicas.*',
        'ctaLabel': 'Ver a plataforma',
        'buttonHref': '#pg-labs',
        'place': 'end',
        'fit': 'contain',
        'frame': 'logo',
        'kenBurns': 'off',
        'reveal': 'up',
        'transition': 'glow',
        'height': 'compact',
      }),
      _sec('pg-why', SectionType.statement, {
        'text': 'Sem base física, o risco clínico cresce.',
        'align': 'center',
        'width': 'narrow',
        'reveal': 'words',
        'bridge': 'word',
        'bridgeLabel': 'ciência aplicada',
        'bridgeSide': 'right',
        'bridgeScale': 0.86,
        'height': 'compact',
      }),
      _sec('pg-problems', SectionType.columns, {
        'kicker': 'O que trava a formação',
        'align': 'left',
        'width': 'wide',
        'reveal': 'up',
        'items': [
          {
            'headline': 'Caixas pretas',
            'body':
                'Equipamentos complexos tratados como mistério. Muitos profissionais operam sem dominar o impacto clínico de cada parâmetro.',
          },
          {
            'headline': 'Erro vira risco',
            'body':
                'Artefatos, pior qualidade diagnóstica e mais risco terapêutico quando o ajuste não tem base física.',
          },
          {
            'headline': 'Acesso desigual',
            'body':
                'Muitas graduações não aprofundam novas tecnologias. A formação continuada some fora dos grandes centros.',
          },
          {
            'headline': 'Prática segura',
            'body':
                'Simulação visual para testar, interpretar e corrigir condutas antes do paciente real.',
            'href': '#pg-labs',
            'linkLabel': 'Labs',
          },
        ],
      }),
      _sec('pg-audience', SectionType.columns, {
        'kicker': 'Valor direto',
        'tone': 'invert',
        'width': 'wide',
        'reveal': 'blur',
        'items': [
          {
            'headline': 'Instituições de ensino',
            'body':
                'Padronizam o ensino prático e escalam formação com evidência de desempenho.',
          },
          {
            'headline': 'Coordenações e docentes',
            'body':
                'Rastreiam evolução por competência e direcionam intervenções pedagógicas.',
          },
          {
            'headline': 'Hospitais-escola',
            'body':
                'Treinam equipes com menor risco e fortalecem decisões antes da prática em paciente real.',
          },
          {
            'headline': 'Clínicas de reabilitação',
            'body':
                'Padronizam condutas com ciência aplicada e reduzem a variabilidade entre profissionais.',
          },
          {
            'headline': 'Estudantes',
            'body':
                'Encurtam a distância entre teoria e prática, com mais segurança para interpretar e decidir.',
          },
          {
            'headline': 'Regiões afastadas',
            'body': 'Atualização em novas tecnologias sem barreira geográfica.',
          },
        ],
      }),
      _sec('pg-mvv-media', SectionType.gallery, {
        'variant': 'showcase',
        'kicker': 'Identidade',
        'headline': 'Ciência, mensagem e plataforma',
        'layout': 'grid',
        'frame': 'screen',
        'reveal': 'scale',
        'items': [
          {
            'caption': 'Mensagem institucional',
            'mediaId': 'mensagem.jpg',
            'frame': 'screen',
          },
          {'caption': 'Marca ProGenia', 'mediaId': 'logo.png', 'frame': 'logo'},
          {
            'caption': 'Painel da plataforma',
            'mediaId': 'dashboard.jpg',
            'frame': 'screen',
          },
        ],
      }),
      _sec('pg-capsulas', SectionType.mediaSplit, {
        'kicker': 'Micro-learning',
        'headline': 'Cápsulas rápidas',
        'body':
            'Conteúdo curto para resolver dúvidas técnicas em **2–10 min**.\n\nCada cápsula parte de uma decisão clínica real, mostra o efeito dos parâmetros e prepara o aluno para módulos completos.',
        'ctaLabel': 'Ver labs',
        'buttonHref': '#pg-labs',
        'mediaId': 'capsula-us.jpg',
        'mediaOnRight': true,
        'fit': 'contain',
        'frame': 'screen',
        'reveal': 'left',
        'parallax': 0.05,
        'mediaMotion': 'focus',
        'transition': 'spotlight',
        'height': 'compact',
      }),
      _sec('pg-labs', SectionType.stickyFeature, {
        'variant': 'chapters',
        'kicker': 'Labs virtuais',
        'headline': 'Da simulação à decisão',
        'ctaLabel': 'Ressonância',
        'buttonHref': '#pg-rm-bleed',
        'body':
            'O aluno simula parâmetros físicos do equipamento e vê o efeito de cada ajuste. Causa e efeito técnico viram decisão mais segura antes da prática clínica.',
        'reveal': 'rise',
        'frame': 'auto',
        'width': 'wide',
        'mediaMotion': 'sheen',
        'transition': 'prism',
        'height': 'compact',
        'items': [
          {
            'caption':
                'Ultrassom diagnóstico — ganho, profundidade, frequência e foco',
            'headline': 'Ultrassom diagnóstico',
            'body':
                'O aluno altera ganho, profundidade, frequência e foco enquanto observa o impacto imediato na leitura da imagem.',
            'mediaId': 'lab-us.jpg',
            'frame': 'tall',
          },
          {
            'caption': 'Ultrassom terapêutico — controles e métricas',
            'headline': 'Ultrassom terapêutico',
            'body':
                'Parâmetros deixam de ser números soltos: intensidade, tempo e área tratada passam a formar uma decisão clínica coerente.',
            'mediaId': 'lab-terapeutico.jpg',
            'frame': 'tall',
          },
          {
            'caption': 'Eletroterapia — eletrodos, parâmetros e leitura 3D',
            'headline': 'Eletroterapia',
            'body':
                'Posicionamento de eletrodos, configuração e resposta visual em 3D conectam técnica, segurança e efeito esperado.',
            'mediaId': 'lab-eletro.jpg',
            'frame': 'tall',
          },
        ],
      }),
      _sec('pg-rm-bleed', SectionType.fullBleed, {
        'caption': 'Ressonância no simulador',
        'mediaId': 'rm.jpg',
        'fit': 'cover',
        'kenBurns': 'brisk',
        'mediaMotion': 'pan',
        'bridge': 'card',
        'bridgeLabel': 'MPR · axial / sagital / coronal',
        'bridgeSide': 'left',
        'height': 'compact',
      }),
      _sec('pg-ia', SectionType.mediaSplit, {
        'kicker': 'Tutor',
        'headline': 'IA no contexto de estudo',
        'ctaLabel': 'Quem apoia',
        'buttonHref': '#pg-partners',
        'body':
            'O tutor responde com base na conversa atual e no catálogo publicado da ProGenia.\n\n**Contexto preservado**, orientação prática e próximos passos transformam dúvida pontual em continuidade de estudo.',
        'mediaId': 'tutor.jpg',
        'mediaOnRight': false,
        'fit': 'contain',
        'frame': 'tall',
        'reveal': 'blur',
        'parallax': 0.05,
        'mediaMotion': 'breathe',
        'transition': 'curtain',
        'bridge': 'orbit',
        'bridgeLabel': 'tutor contextual',
        'bridgeSide': 'left',
      }),
      _sec('pg-dash', SectionType.mediaSplit, {
        'kicker': 'Plataforma',
        'headline': 'Painel da formação',
        'body':
            'Desempenho, trilhas e evidência pedagógica num só lugar.\n\nA coordenação identifica lacunas; o docente direciona intervenções; o aluno enxerga sua própria evolução.',
        'mediaId': 'dashboard.jpg',
        'mediaOnRight': true,
        'fit': 'contain',
        'frame': 'screen',
        'reveal': 'scale',
        'tone': 'wash',
        'mediaMotion': 'glide',
        'transition': 'spotlight',
      }),
      _sec('pg-stats', SectionType.stats, {
        'kicker': 'Ritmo',
        'align': 'center',
        'reveal': 'up',
        'items': [
          {'value': '2–10', 'label': 'minutos por cápsula'},
          {'value': '3', 'label': 'laboratórios guiados'},
          {'value': '0', 'label': 'risco em paciente real'},
        ],
      }),
      _sec('pg-partners', SectionType.logoGrid, {
        'kicker': 'Vocação institucional',
        'headline': 'Quem apoia',
        'align': 'center',
        'reveal': 'in',
        'mediaMotion': 'pulse',
        'items': [
          {'label': 'GIIMUS', 'mediaId': 'giimus.png'},
          {'label': 'USP', 'mediaId': 'usp.png'},
          {'label': 'FAEPA', 'mediaId': 'faepa.png'},
          {'label': 'FFCLRP USP', 'mediaId': 'ffclrp.png'},
          {'label': 'Parceiro', 'mediaId': 'parceiro.png'},
          {'label': 'FMRP', 'mediaId': 'fmrp.png'},
          {'label': 'HC Ribeirão Preto', 'mediaId': 'hcrp.png'},
        ],
      }),
      _sec('pg-cta', SectionType.ctaClose, {
        'variant': 'manifesto',
        'kicker': 'Próximo passo',
        'headline': 'A ponte entre conhecimento e prática segura',
        'body':
            'Se a instituição busca formar quem compreende, interpreta e decide com base científica, a ProGenia é o caminho. Voltar aos [labs](#pg-labs).',
        'buttonLabel': 'Falar com a ProGenia',
        'buttonHref': '#pg-hero',
        'align': 'center',
        'tone': 'invert',
        'reveal': 'up',
        'height': 'compact',
      }),
    ],
  );
}

Project manejoProject([DateTime? updatedAt]) {
  return Project(
    id: 'starter-manejo',
    title: 'Manejo Inteligente',
    updatedAt: updatedAt ?? DateTime.now(),
    theme: const PageTheme(
      preset: ThemePreset.ink,
      accentOverride: '#d32f2f',
      secondaryOverride: '#6f000f',
      bgOverride: '#fdf2f2',
      surfaceOverride: '#fffaf7',
      textOverride: '#1a1112',
      mutedOverride: '#6e4c50',
      logoMediaId: 'wordmark.png',
      motion: 1.02,
      density: Density.compact,
      typeScale: TypeScale.regular,
      radius: RadiusScale.sharp,
      typography: TypographyStyle.modern,
      displayFont: FontChoice.system,
      bodyFont: FontChoice.humanist,
      background: BackgroundStyle.aura,
      pageWidth: PageWidth.standard,
      motionProfile: MotionProfile.organic,
      sectionFocus: true,
    ),
    sections: [
      _sec('mi-hero', SectionType.cinematicHero, {
        'variant': 'brand',
        'kicker': 'Holding Agrobyte',
        'headline': '',
        'logoAlt': 'Manejo Inteligente',
        'subhead':
            'Organizar a operação, reduzir retrabalho e acelerar decisões no curral e no escritório.',
        'ctaLabel': 'Ver a solução',
        'buttonHref': '#mi-solucao',
        'place': 'end',
        'fit': 'contain',
        'frame': 'logo',
        'kenBurns': 'off',
        'reveal': 'up',
        'transition': 'curtain',
        'height': 'compact',
      }),
      _sec('mi-desafio', SectionType.statement, {
        'text': 'O manejo manual reduz eficiência e come a rentabilidade.',
        'align': 'center',
        'width': 'narrow',
        'reveal': 'words',
        'bridge': 'word',
        'bridgeLabel': 'do papel ao dado',
        'bridgeSide': 'right',
        'bridgeScale': 0.88,
        'height': 'compact',
      }),
      _sec('mi-manual', SectionType.columns, {
        'kicker': 'O desafio',
        'width': 'wide',
        'reveal': 'up',
        'bridge': 'media',
        'bridgeMediaId': 'mobile.jpg',
        'bridgeLabel': 'operação móvel',
        'bridgeSide': 'right',
        'bridgeScale': 0.72,
        'items': [
          {
            'headline': 'Registro em papel',
            'body':
                'Anotações dispersas, preenchimento manual, erro, perda e retrabalho no campo.',
          },
          {
            'headline': 'Dados inacessíveis',
            'body':
                'Difícil consultar e comparar. Sem visão consolidada, a decisão atrasa e perde precisão.',
          },
          {
            'headline': 'Sem conectividade',
            'body':
                'O papel impede o dado na hora da operação. A equipe perde o tempo real.',
          },
        ],
      }),
      _sec('mi-solucao', SectionType.mediaSplit, {
        'variant': 'product',
        'kicker': 'A solução',
        'headline': 'Equipamento + sistema',
        'body':
            'A central envia a pesagem para o Manejo Inteligente no celular e no computador. A operação fica num só lugar. Veja o [Dito](#mi-dito) e o [blog](#mi-blog-bleed).',
        'ctaLabel': 'Ecossistema',
        'buttonHref': '#mi-eco',
        'mediaId': 'dashboard.jpg',
        'mediaOnRight': true,
        'fit': 'contain',
        'frame': 'screen',
        'reveal': 'left',
        'parallax': 0.05,
        'mediaMotion': 'sheen',
        'transition': 'spotlight',
        'bridge': 'beam',
        'bridgeLabel': 'campo ↔ escritório',
        'bridgeSide': 'center',
        'height': 'compact',
      }),
      _sec('mi-pilares', SectionType.columns, {
        'kicker': 'No curral',
        'tone': 'invert',
        'width': 'wide',
        'reveal': 'scale',
        'items': [
          {
            'headline': 'Sem internet',
            'body':
                'Funciona offline no curral. Quando a conexão volta, sincroniza sozinho — sem perda.',
          },
          {
            'headline': 'Resultados imediatos',
            'body':
                'Ganho de peso por animal e por lote. Decidir com o dado atualizado, não com caderno.',
          },
          {
            'headline': 'Uma operação',
            'body':
                'Campo, balança e escritório no mesmo fluxo. Menos retrabalho, mais controle.',
          },
        ],
      }),
      _sec('mi-eco', SectionType.stickyFeature, {
        'variant': 'product',
        'kicker': 'Ecossistema',
        'headline': 'Celular, web, sincronia',
        'ctaLabel': 'Hardware',
        'buttonHref': '#mi-hardware',
        'body':
            'Gestão no iOS e Android. Relatórios no navegador. Dados acessíveis em qualquer dispositivo, sem furo na operação.',
        'reveal': 'rise',
        'frame': 'auto',
        'width': 'wide',
        'mediaMotion': 'glide',
        'transition': 'prism',
        'height': 'compact',
        'items': [
          {
            'caption': 'App — campo, consulta e registro',
            'headline': 'Operação no campo',
            'body':
                'Registro, consulta e pesagem no celular, mesmo sem internet. A equipe continua trabalhando no ritmo do curral.',
            'mediaId': 'mobile.jpg',
            'frame': 'screen',
          },
          {
            'caption': 'Web — indicadores e rotina centralizada',
            'headline': 'Visão no escritório',
            'body':
                'Indicadores, lotes e histórico sincronizados no navegador para comparar resultados e decidir com contexto.',
            'mediaId': 'dashboard.jpg',
            'frame': 'screen',
          },
        ],
      }),
      _sec('mi-hardware', SectionType.mediaSplit, {
        'kicker': 'Peso estável',
        'headline': 'Estabilização eletrônica',
        'body':
            '**Central inteligente** estabiliza a carga com precisão e monitora em tempo real.\n\n**Conexão automática** com barras de pesagem — menos ajuste manual, mais consistência.',
        'mediaId': 'hardware.jpg',
        'mediaOnRight': false,
        'fit': 'contain',
        'frame': 'screen',
        'reveal': 'right',
        'parallax': 0.04,
        'tone': 'wash',
        'mediaMotion': 'focus',
        'transition': 'spotlight',
        'bridge': 'orbit',
        'bridgeLabel': 'peso estável',
        'bridgeSide': 'left',
        'bridgeScale': 0.74,
        'height': 'compact',
      }),
      _sec('mi-dito', SectionType.mediaSplit, {
        'variant': 'asymmetric',
        'kicker': 'Assistente',
        'headline': "Vaqueiro eletrônico 'Dito'",
        'ctaLabel': 'Blog',
        'buttonHref': '#mi-blog-bleed',
        'body':
            'Consulta lotes em segundos e destaca tendências sem interromper a rotina.\n\n**Pergunte, compare e aja:** o Dito mantém informações organizadas e oferece apoio contínuo em cada etapa do manejo.',
        'mediaId': 'dito.jpg',
        'mediaOnRight': true,
        'fit': 'contain',
        'frame': 'tall',
        'reveal': 'left',
        'parallax': 0.05,
        'mediaMotion': 'float',
        'bridge': 'card',
        'bridgeLabel': 'Dito · apoio 24/7',
        'bridgeSide': 'right',
        'height': 'compact',
      }),
      _sec('mi-blog-bleed', SectionType.mediaSplit, {
        'variant': 'asymmetric',
        'kicker': 'Conteúdo',
        'headline': 'Blog e portal de notícias',
        'body':
            'Mercado, sanidade, vacinação e prática de campo reunidos em leituras rápidas.\n\nInformação aplicável para antecipar decisões. [Abrir o blog](https://manejo.in/blog).',
        'mediaId': 'blog.jpg',
        'mediaOnRight': false,
        'frame': 'tall',
        'fit': 'cover',
        'focalX': 0.82,
        'focalY': 0.12,
        'reveal': 'right',
        'parallax': 0.04,
        'mediaMotion': 'pan',
        'transition': 'prism',
        'height': 'compact',
      }),
      _sec('mi-inovacao', SectionType.columns, {
        'kicker': 'Inovação',
        'tone': 'invert',
        'width': 'wide',
        'reveal': 'blur',
        'items': [
          {
            'headline': 'Brincos RFID',
            'body':
                'Identificação automática em fase final de certificação — menos erro, menos tempo de registro.',
          },
          {
            'headline': 'Gestão unificada',
            'body':
                'Integração total com o Manejo Inteligente para visão única do rebanho.',
          },
          {
            'headline': 'Apartação pós-peso',
            'body': 'Lotes apartados depois da pesagem, no fluxo do curral.',
          },
        ],
      }),
      _sec('mi-stats', SectionType.stats, {
        'kicker': 'Campo',
        'align': 'center',
        'reveal': 'up',
        'items': [
          {'value': '0', 'label': 'papel no curral'},
          {'value': '24/7', 'label': 'Dito à disposição'},
          {'value': 'BR', 'label': 'consultores no país'},
        ],
      }),
      _sec('mi-cta', SectionType.ctaClose, {
        'variant': 'brand',
        'kicker': 'Próximo passo',
        'headline': 'Pronto para transformar a pecuária?',
        'body':
            'Demonstração na sua operação. Implantação assistida. Evolução constante do sistema. Ver a [solução](#mi-solucao) de novo.',
        'buttonLabel': 'Agendar demonstração',
        'buttonHref': 'https://manejo.in/blog',
        'align': 'center',
        'tone': 'invert',
        'reveal': 'up',
        'height': 'compact',
      }),
    ],
  );
}

Project polimixProject([DateTime? updatedAt]) {
  return Project(
    id: 'starter-polimix',
    title: 'PXA Polimix',
    updatedAt: updatedAt ?? DateTime.now(),
    theme: const PageTheme(
      preset: ThemePreset.grove,
      accentOverride: '#75b82a',
      secondaryOverride: '#b2d235',
      bgOverride: '#f2f5ed',
      surfaceOverride: '#ffffff',
      textOverride: '#10251b',
      mutedOverride: '#52645a',
      logoMediaId: 'logo.png',
      motion: 1,
      density: Density.compact,
      typeScale: TypeScale.quiet,
      radius: RadiusScale.soft,
      typography: TypographyStyle.technical,
      displayFont: FontChoice.condensed,
      bodyFont: FontChoice.humanist,
      background: BackgroundStyle.aura,
      pageWidth: PageWidth.standard,
      motionProfile: MotionProfile.precise,
      sectionFocus: false,
    ),
    sections: [
      _sec('pxa-hero', SectionType.cinematicHero, {
        'variant': 'brand',
        'kicker': 'ISCC PLUS · ISCC EU',
        'headline': 'Innovation & technology for tire circular economy.',
        'logoAlt': 'PXA Polimix',
        'subhead':
            'We turn End-of-Life Tires (ELTs) into high-quality raw materials for industry through innovative and sustainable technology, enabling materials to re-enter the circular economy.\n\nEnergy self-sufficient process certified by ISCC PLUS (rCB & TPO) and ISCC EU (TPO).',
        'ctaLabel': 'Explore the cycle',
        'buttonHref': '#pxa-impact',
        'mediaId': 'hero.jpg',
        'place': 'end',
        'fit': 'cover',
        'frame': 'wide',
        'overlay': 0.54,
        'kenBurns': 'slow',
        'reveal': 'wipe',
        'mediaMotion': 'still',
        'transition': 'cycle',
        'height': 'compact',
      }),
      _sec('pxa-impact', SectionType.stats, {
        'kicker': 'From end-of-life tires to circular value',
        'align': 'center',
        'reveal': 'scale',
        'transition': 'cycle',
        'height': 'compact',
        'items': [
          {'value': '10M+', 'label': 'ELTs processed since 2015'},
          {'value': '100,000+', 'label': 'tons processed since 2015'},
          {'value': '100%', 'label': 'transformed with no waste'},
        ],
      }),
      _sec('pxa-promise', SectionType.statement, {
        'text':
            '100% of ELTs received are transformed into products and raw materials. No waste generated.',
        'reveal': 'words',
        'transition': 'glow',
        'height': 'compact',
        'align': 'center',
      }),
      _sec('pxa-start', SectionType.mediaSplit, {
        'variant': 'default',
        'kicker': 'The starting point',
        'headline': 'A tire is not the end of the road.',
        'body':
            'When an end-of-life tire reaches PXA, its materials begin a new industrial cycle.\n\nSustainable technology recovers **rCB**, **TPO**, **steel** and **process gas** with traceability — so they return to industry instead of becoming waste.',
        'mediaId': 'wheel.png',
        'mediaOnRight': true,
        'fit': 'contain',
        'frame': 'logo',
        'reveal': 'left',
        'mediaMotion': 'spin',
        'transition': 'cycle',
        'height': 'compact',
      }),
      _sec('pxa-yields', SectionType.stats, {
        'kicker': 'PXA recovery technology · four outputs, one cycle',
        'align': 'center',
        'reveal': 'scale',
        'transition': 'ripple',
        'height': 'compact',
        'items': [
          {'value': '28%', 'label': 'rCB · recovered carbon black'},
          {'value': '35%', 'label': 'TPO · tire pyrolysis oil'},
          {'value': '27%', 'label': 'Steel · recovered for steelmaking'},
          {'value': '10%', 'label': 'Gas · process energy on site'},
        ],
      }),
      _sec('pxa-cycle', SectionType.columns, {
        'kicker': 'The circular economy in practice',
        'width': 'wide',
        'reveal': 'rise',
        'transition': 'tread',
        'height': 'compact',
        'bridge': 'ring',
        'bridgeSide': 'center',
        'bridgeLabel': 'Into the process',
        'bridgeScale': 0.92,
        'items': [
          {
            'headline': 'End-of-life tire',
            'body':
                'ELTs arrive as the starting point — not the end of the road.',
          },
          {
            'headline': 'PXA recovery',
            'body':
                'One integrated technology separates rCB, TPO, steel and process gas.',
          },
          {
            'headline': 'Recovered materials',
            'body':
                'High-quality raw materials, ready to replace virgin resources.',
          },
          {
            'headline': 'Industrial applications',
            'body':
                'Tires, plastics, chemicals, petrochemicals and steelmaking.',
          },
          {
            'headline': 'New products',
            'body':
                'Materials re-enter the value chain and the cycle starts again.',
          },
        ],
      }),
      _sec('pxa-process', SectionType.columns, {
        'kicker':
            'From ELTs to high-value materials · maximum recovery, no waste',
        'width': 'wide',
        'reveal': 'up',
        'transition': 'tread',
        'height': 'compact',
        'items': [
          {
            'headline': 'Shredding',
            'body': 'ELTs are shredded into smaller pieces for controlled processing.',
          },
          {
            'headline': 'Steel separation',
            'body':
                'Steel is mechanically separated and recovered before pyrolysis.',
          },
          {
            'headline': 'Continuous pyrolysis',
            'body':
                'Tire pieces are processed in continuous, oxygen-controlled pyrolysis reactors.',
          },
          {
            'headline': 'Products recovery',
            'body':
                'TPO, process gas and rCB are recovered, separated and refined.',
          },
          {
            'headline': 'Finishing & quality control',
            'body':
                'Materials are refined, quality-controlled and prepared for customers.',
          },
        ],
      }),
      _sec('pxa-products', SectionType.stickyFeature, {
        'variant': 'chapters',
        'kicker': 'Our products',
        'headline': 'High performance. Lower impact.',
        'body':
            'Through advanced recovery technology, PXA transforms end-of-life tires into high-quality raw materials that replace virgin resources, reduce emissions and create value for multiple industries.',
        'frame': 'wide',
        'width': 'wide',
        'reveal': 'rise',
        'mediaMotion': 'sheen',
        'transition': 'prism',
        'height': 'compact',
        'items': [
          {
            'caption': 'Recovered carbon black',
            'headline': '28% rCB · Circular carbon. Real performance.',
            'body':
                'rCB has technical properties for new and retread tires, rubber goods, plastics, compounds and pigments — a competitive alternative to conventional carbon black, with a lower footprint.\n\n**Why it matters**\nLower carbon footprint vs. virgin carbon black · Competitive performance · Circular, responsible sourcing · Consistent quality and reliable supply\n\n**Typical uses**\nNew tires · Retreads · Rubber products · Plastics & compounds · Pigments',
            'mediaId': 'rcb.png',
            'frame': 'wide',
          },
          {
            'caption': 'Tire pyrolysis oil',
            'headline': '35% TPO · Energy today. Feedstock tomorrow.',
            'body':
                'TPO is a versatile energy and feedstock resource for co-processing, alternative fuel blends, and chemical or petrochemical industries. Its biogenic carbon content — **68%**, confirmed by C-14 analysis — strengthens circularity and decarbonization pathways.\n\n**Why it matters**\nHigh biogenic fraction · Co-processing and energy use · Feedstock for chemicals · Lower-emission pathways\n\n**Typical uses**\nCement-kiln co-processing · Alternative fuel blends · Chemical industry · Petrochemical industry',
            'mediaId': 'tpo.png',
            'frame': 'wide',
          },
          {
            'caption': 'Recovered steel',
            'headline': '27% steel · Strong. Reliable. Responsible.',
            'body':
                'Steel is mechanically separated from ELTs and recovered for direct reuse in steelmaking and metallurgical processes — a secondary raw material that reduces virgin demand and emissions.\n\n**Why it matters**\nHigh purity and consistent quality · Direct reuse in steelmaking · Less virgin raw material · Traceable supply\n\n**Typical uses**\nSteelmaking · Rebar & long products · Metal products · Metallurgical processes',
            'mediaId': 'steel.png',
            'frame': 'wide',
          },
        ],
      }),
      _sec('pxa-applications', SectionType.gallery, {
        'variant': 'default',
        'kicker': 'Our materials. Multiple applications.',
        'headline': 'Recovered materials return to industry.',
        'tone': 'invert',
        'align': 'center',
        'width': 'wide',
        'reveal': 'fold',
        'frame': 'photo',
        'layout': 'grid',
        'mediaMotion': 'sheen',
        'transition': 'sweep',
        'items': [
          {
            'caption':
                '**Tire & rubber**\nNew tires, retreads and rubber products',
            'mediaId': 'app-rubber.png',
            'frame': 'photo',
          },
          {
            'caption':
                '**Plastics & compounds**\nPlastics, compounds and pigments',
            'mediaId': 'app-plastics.png',
            'frame': 'photo',
          },
          {
            'caption':
                '**Chemical & petrochemical**\nTPO as industrial feedstock',
            'mediaId': 'app-chemical.png',
            'frame': 'photo',
          },
          {
            'caption':
                '**Steel & metallurgical**\nDirect reuse in steelmaking',
            'mediaId': 'app-steel.png',
            'frame': 'photo',
          },
        ],
      }),
      _sec('pxa-plant', SectionType.fullBleed, {
        'caption':
            'PXA · technology designed for measurable, traceable impact',
        'mediaId': 'plant.png',
        'fit': 'cover',
        'frame': 'wide',
        'kenBurns': 'brisk',
        'mediaMotion': 'pan',
        'transition': 'cycle',
        'height': 'compact',
      }),
      _sec('pxa-pillars', SectionType.columns, {
        'kicker': 'Sustainability in practice, not just in words',
        'width': 'wide',
        'reveal': 'rise',
        'transition': 'cycle',
        'height': 'compact',
        'bridge': 'orbit',
        'bridgeSide': 'center',
        'bridgeLabel': 'From practice to proof',
        'bridgeScale': 0.9,
        'items': [
          {
            'headline': 'Energy self-sufficiency',
            'body':
                'Pyrolysis gas heats the reactors as an internal energy source, reducing external consumption.',
          },
          {
            'headline': 'Lower carbon footprint',
            'body':
                'A significantly lower footprint than traditional tire disposal routes, contributing to industrial decarbonization.',
          },
          {
            'headline': 'Circular by design',
            'body':
                '100% of received ELTs become products and raw materials. No waste generated.',
          },
          {
            'headline': 'Responsible solutions',
            'body':
                'Environmental performance, economic value and supply-chain security for global markets.',
          },
        ],
      }),
      _sec('pxa-standards', SectionType.columns, {
        'kicker': 'Certified. Transparent. Trusted.',
        'width': 'wide',
        'reveal': 'fold',
        'transition': 'spotlight',
        'height': 'compact',
        'items': [
          {
            'headline': 'ISO 14067',
            'body':
                'Product carbon footprint reporting that quantifies environmental performance.',
          },
          {
            'headline': 'GHG inventory',
            'body':
                'CO₂ monitoring across Scopes 1, 2 and 3, with a dedicated TPO GHG assessment.',
          },
          {
            'headline': 'ISCC PLUS',
            'body':
                'rCB and TPO on a traceable, verified sustainable pathway.',
          },
          {
            'headline': 'ISCC EU',
            'body':
                'Certified TPO pathways aligned with international best practice.',
          },
        ],
      }),
      _sec('pxa-certified', SectionType.stats, {
        'kicker': 'Measurable impact · C-14 and international standards',
        'align': 'center',
        'tone': 'wash',
        'reveal': 'scale',
        'transition': 'cycle',
        'height': 'compact',
        'items': [
          {
            'value': '68%',
            'label': 'biogenic fraction in TPO · C-14 analysis',
          },
          {
            'value': '>80%',
            'label': 'GHG reduction versus fossil marine fuels',
          },
          {'value': 'ISCC', 'label': 'PLUS and EU certified pathways'},
        ],
      }),
      _sec('pxa-close', SectionType.mediaSplit, {
        'variant': 'editorial',
        'kicker': 'Transforming ELTs into value',
        'headline': "Let's build a circular future together.",
        'body':
            'Circular solutions. Responsible choices. A better world.\n\n[comercialpxa@polimix.com.br](mailto:comercialpxa@polimix.com.br)\n\n[@polimix](https://www.instagram.com/polimix) · Santana de Parnaíba — SP, Brazil\n\n[www.polimix.com.br](https://www.polimix.com.br)',
        'ctaLabel': 'Talk to PXA',
        'buttonHref': 'mailto:comercialpxa@polimix.com.br',
        'mediaId': 'qr.png',
        'mediaOnRight': true,
        'fit': 'contain',
        'frame': 'auto',
        'tone': 'invert',
        'reveal': 'up',
        'mediaMotion': 'sheen',
        'transition': 'prism',
        'height': 'compact',
      }),
    ],
  );
}
