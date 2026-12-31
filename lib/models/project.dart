import 'package:uuid/uuid.dart';

import 'media.dart';
import 'section.dart';
import 'theme.dart';

export 'media.dart';
export 'section.dart';
export 'theme.dart';

const _uuid = Uuid();

class Project {
  Project({
    required this.id,
    required this.title,
    this.language = 'pt-BR',
    required this.updatedAt,
    required this.theme,
    required this.sections,
    this.media = const {},
  });

  final String id;
  final String title;
  final String language;
  final DateTime updatedAt;
  final PageTheme theme;
  final List<PageSection> sections;
  final Map<String, MediaAsset> media;

  Project copyWith({
    String? title,
    String? language,
    DateTime? updatedAt,
    PageTheme? theme,
    List<PageSection>? sections,
    Map<String, MediaAsset>? media,
  }) {
    return Project(
      id: id,
      title: title ?? this.title,
      language: language ?? this.language,
      updatedAt: updatedAt ?? this.updatedAt,
      theme: theme ?? this.theme,
      sections: sections ?? this.sections,
      media: media ?? this.media,
    );
  }

  Project touched() => copyWith(updatedAt: DateTime.now());

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'language': language,
    'updatedAt': updatedAt.toIso8601String(),
    'theme': theme.toJson(),
    'sections': sections.map((s) => s.toJson()).toList(),
    'media': media.map((key, value) => MapEntry(key, value.toJson())),
  };

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      title: json['title'] as String? ?? 'Sem título',
      language: json['language'] as String? ?? 'pt-BR',
      updatedAt:
          DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
      theme: PageTheme.fromJson(
        Map<String, dynamic>.from(json['theme'] as Map? ?? {}),
      ),
      sections: (json['sections'] as List? ?? [])
          .whereType<Map>()
          .map((e) => PageSection.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      media: (json['media'] as Map? ?? {}).map(
        (key, value) => MapEntry(
          '$key',
          MediaAsset.fromJson(Map<String, dynamic>.from(value as Map)),
        ),
      ),
    );
  }

  factory Project.blank({ThemePreset preset = ThemePreset.porcelain}) {
    return Project(
      id: _uuid.v4(),
      title: 'Nova página',
      updatedAt: DateTime.now(),
      theme: PageTheme(preset: preset),
      sections: [
        PageSection(id: _uuid.v4(), type: SectionType.cinematicHero),
        PageSection(id: _uuid.v4(), type: SectionType.statement),
        PageSection(id: _uuid.v4(), type: SectionType.mediaSplit),
        PageSection(id: _uuid.v4(), type: SectionType.stickyFeature),
        PageSection(id: _uuid.v4(), type: SectionType.stats),
        PageSection(id: _uuid.v4(), type: SectionType.ctaClose),
      ],
    );
  }

  static String newId() => _uuid.v4();
}

class ProjectSummary {
  const ProjectSummary({
    required this.id,
    required this.title,
    required this.updatedAt,
    required this.preset,
    required this.sectionCount,
  });

  final String id;
  final String title;
  final DateTime updatedAt;
  final ThemePreset preset;
  final int sectionCount;
}
