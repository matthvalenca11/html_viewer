import 'package:flutter_test/flutter_test.dart';
import 'package:html_viewer/data/bitmap_convert.dart';
import 'package:html_viewer/models/project.dart';
import 'package:image/image.dart' as img;

void main() {
  test('converte PNG para bitmap JPEG ou PNG', () {
    final src = img.Image(width: 24, height: 16);
    img.fill(src, color: img.ColorRgb8(20, 80, 160));
    final png = img.encodePng(src);
    final out = rasterizeToBitmap(png);
    expect(out.ext, anyOf('jpg', 'png'));
    expect(out.bytes, isNotEmpty);
    expect(isGifBytes(out.bytes), isFalse);
    expect(out.analysis.width, 24);
    expect(out.analysis.height, 16);
    expect(out.analysis.palette, isNotEmpty);
  });

  test('preserva GIF', () {
    final gif = <int>[
      ...[0x47, 0x49, 0x46, 0x38, 0x39, 0x61],
      ...List<int>.filled(20, 0),
    ];
    final out = rasterizeToBitmap(gif);
    expect(out.ext, 'gif');
    expect(out.mime, 'image/gif');
  });

  test('metadados de mídia persistem no projeto', () {
    const media = MediaAsset(
      id: 'a.png',
      width: 800,
      height: 600,
      byteLength: 1200,
      role: MediaRole.product,
      palette: ['#112233', '#abcdef'],
      luminance: 0.42,
      focalX: 0.3,
      focalY: 0.7,
    );
    final project = Project.blank().copyWith(media: const {'a.png': media});
    final restored = Project.fromJson(project.toJson());
    expect(restored.media['a.png']?.role, MediaRole.product);
    expect(restored.media['a.png']?.focalX, 0.3);
    expect(restored.media['a.png']?.palette, contains('#abcdef'));
  });

  test('tema harmoniza com paleta analisada', () {
    const media = MediaAsset(
      id: 'brand.png',
      width: 400,
      height: 200,
      byteLength: 900,
      role: MediaRole.logo,
      palette: ['#126e82', '#e7f4f5'],
      luminance: 0.7,
    );
    final theme = const PageTheme().harmonizedWith(
      media,
      PaletteHarmony.analogous,
    );
    expect(theme.accentOverride, '#126e82');
    expect(theme.secondaryOverride, isNotNull);
    expect(theme.bgOverride, isNotNull);
  });
}
