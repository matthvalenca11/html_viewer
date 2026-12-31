import 'dart:typed_data';

import 'package:image/image.dart' as img;

import '../models/media.dart';

class BitmapImage {
  const BitmapImage({
    required this.bytes,
    required this.mime,
    required this.ext,
    required this.analysis,
  });

  final List<int> bytes;
  final String mime;
  final String ext;
  final BitmapAnalysis analysis;
}

class BitmapAnalysis {
  const BitmapAnalysis({
    required this.width,
    required this.height,
    required this.palette,
    required this.luminance,
    required this.suggestedRole,
  });

  final int width;
  final int height;
  final List<String> palette;
  final double luminance;
  final MediaRole suggestedRole;
}

bool isGifBytes(List<int> bytes) {
  if (bytes.length < 6) return false;
  final sig = String.fromCharCodes(bytes.take(6));
  return sig == 'GIF87a' || sig == 'GIF89a';
}

/// Converte qualquer raster decodificável para JPEG/PNG (bitmap).
/// GIF animado permanece GIF para não perder o movimento.
BitmapImage rasterizeToBitmap(List<int> input, {int maxEdge = 2600}) {
  if (isGifBytes(input)) {
    final decoded = img.decodeGif(Uint8List.fromList(input));
    return BitmapImage(
      bytes: input,
      mime: 'image/gif',
      ext: 'gif',
      analysis: decoded == null ? _fallbackAnalysis() : analyzeBitmap(decoded),
    );
  }

  final decoded = img.decodeImage(Uint8List.fromList(input));
  if (decoded == null) {
    return BitmapImage(
      bytes: input,
      mime: 'image/jpeg',
      ext: 'jpg',
      analysis: _fallbackAnalysis(),
    );
  }

  var work = decoded;
  if (work.width > maxEdge || work.height > maxEdge) {
    work = img.copyResize(
      work,
      width: work.width >= work.height ? maxEdge : null,
      height: work.height > work.width ? maxEdge : null,
      interpolation: img.Interpolation.linear,
    );
  }

  final analysis = analyzeBitmap(work);
  final hasTransparency = _hasTransparency(work);
  if (hasTransparency || analysis.suggestedRole == MediaRole.logo) {
    return BitmapImage(
      bytes: img.encodePng(work, level: 6),
      mime: 'image/png',
      ext: 'png',
      analysis: analysis,
    );
  }

  return BitmapImage(
    bytes: img.encodeJpg(work, quality: 88),
    mime: 'image/jpeg',
    ext: 'jpg',
    analysis: analysis,
  );
}

BitmapAnalysis analyzeBitmap(img.Image image) {
  final bins = <int, int>{};
  var light = 0.0;
  var saturation = 0.0;
  var opaque = 0;
  var transparent = 0;
  final step = (image.width > image.height ? image.width : image.height) ~/ 96;
  final stride = step.clamp(1, 24);

  for (var y = 0; y < image.height; y += stride) {
    for (var x = 0; x < image.width; x += stride) {
      final p = image.getPixel(x, y);
      if (p.a < 220) {
        transparent++;
        continue;
      }
      final r = p.r.toInt().clamp(0, 255);
      final g = p.g.toInt().clamp(0, 255);
      final b = p.b.toInt().clamp(0, 255);
      final maxC = [r, g, b].reduce((a, b) => a > b ? a : b);
      final minC = [r, g, b].reduce((a, b) => a < b ? a : b);
      saturation += maxC == 0 ? 0 : (maxC - minC) / maxC;
      light += (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255;
      opaque++;
      final key = ((r >> 4) << 8) | ((g >> 4) << 4) | (b >> 4);
      bins[key] = (bins[key] ?? 0) + 1;
    }
  }

  final ranked = bins.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  final palette = <String>[];
  for (final entry in ranked) {
    final r = ((entry.key >> 8) & 0xf) * 17;
    final g = ((entry.key >> 4) & 0xf) * 17;
    final b = (entry.key & 0xf) * 17;
    final color = '#${_hex(r)}${_hex(g)}${_hex(b)}';
    if (palette.every((existing) => _colorDistance(existing, color) > 62)) {
      palette.add(color);
    }
    if (palette.length == 5) break;
  }
  if (palette.isEmpty) palette.add('#808080');

  final total = opaque + transparent;
  final alphaRatio = total == 0 ? 0.0 : transparent / total;
  final ratio = image.height == 0 ? 1.0 : image.width / image.height;
  final avgSat = opaque == 0 ? 0.0 : saturation / opaque;
  final role = alphaRatio > 0.08 || ratio > 3.0 || ratio < 0.28
      ? MediaRole.logo
      : ratio > 1.2 && ratio < 2.1 && avgSat < 0.36
      ? MediaRole.screen
      : MediaRole.photo;

  return BitmapAnalysis(
    width: image.width,
    height: image.height,
    palette: palette,
    luminance: opaque == 0 ? 0.5 : light / opaque,
    suggestedRole: role,
  );
}

bool _hasTransparency(img.Image image) {
  if (image.numChannels < 4) return false;
  final stride = ((image.width * image.height) ~/ 12000).clamp(1, 80);
  var i = 0;
  for (final p in image) {
    if (i++ % stride == 0 && p.a < 250) return true;
  }
  return false;
}

BitmapAnalysis _fallbackAnalysis() => const BitmapAnalysis(
  width: 0,
  height: 0,
  palette: ['#808080'],
  luminance: 0.5,
  suggestedRole: MediaRole.photo,
);

String _hex(int value) => value.toRadixString(16).padLeft(2, '0');

double _colorDistance(String a, String b) {
  int part(String value, int start) =>
      int.parse(value.substring(start, start + 2), radix: 16);
  final dr = part(a, 1) - part(b, 1);
  final dg = part(a, 3) - part(b, 3);
  final db = part(a, 5) - part(b, 5);
  return (dr * dr + dg * dg + db * db).toDouble();
}
