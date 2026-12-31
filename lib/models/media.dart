enum MediaRole {
  photo,
  product,
  screen,
  logo,
  ambient;

  String get label => switch (this) {
    MediaRole.photo => 'Foto',
    MediaRole.product => 'Produto',
    MediaRole.screen => 'Tela',
    MediaRole.logo => 'Marca',
    MediaRole.ambient => 'Ambiente',
  };
}

class MediaAsset {
  const MediaAsset({
    required this.id,
    required this.width,
    required this.height,
    required this.byteLength,
    required this.role,
    required this.palette,
    required this.luminance,
    this.focalX = 0.5,
    this.focalY = 0.5,
  });

  final String id;
  final int width;
  final int height;
  final int byteLength;
  final MediaRole role;
  final List<String> palette;
  final double luminance;
  final double focalX;
  final double focalY;

  double get aspectRatio => height == 0 ? 1 : width / height;

  MediaAsset copyWith({
    MediaRole? role,
    double? focalX,
    double? focalY,
    List<String>? palette,
  }) {
    return MediaAsset(
      id: id,
      width: width,
      height: height,
      byteLength: byteLength,
      role: role ?? this.role,
      palette: palette ?? this.palette,
      luminance: luminance,
      focalX: focalX ?? this.focalX,
      focalY: focalY ?? this.focalY,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'width': width,
    'height': height,
    'byteLength': byteLength,
    'role': role.name,
    'palette': palette,
    'luminance': luminance,
    'focalX': focalX,
    'focalY': focalY,
  };

  factory MediaAsset.fromJson(Map<String, dynamic> json) {
    final roleName = json['role'] as String? ?? MediaRole.photo.name;
    return MediaAsset(
      id: json['id'] as String? ?? '',
      width: (json['width'] as num?)?.toInt() ?? 0,
      height: (json['height'] as num?)?.toInt() ?? 0,
      byteLength: (json['byteLength'] as num?)?.toInt() ?? 0,
      role: MediaRole.values.firstWhere(
        (r) => r.name == roleName,
        orElse: () => MediaRole.photo,
      ),
      palette: (json['palette'] as List? ?? const [])
          .whereType<String>()
          .toList(),
      luminance: (json['luminance'] as num?)?.toDouble() ?? 0.5,
      focalX: (json['focalX'] as num?)?.toDouble() ?? 0.5,
      focalY: (json['focalY'] as num?)?.toDouble() ?? 0.5,
    );
  }
}
