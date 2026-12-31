import 'package:flutter/material.dart';

enum PreviewDevice {
  responsive,
  phonePortrait,
  phoneLandscape,
  tabletPortrait,
  tabletLandscape,
  desktop;

  String get label => switch (this) {
    PreviewDevice.responsive => 'Responsivo',
    PreviewDevice.phonePortrait => 'Celular retrato',
    PreviewDevice.phoneLandscape => 'Celular paisagem',
    PreviewDevice.tabletPortrait => 'Tablet retrato',
    PreviewDevice.tabletLandscape => 'Tablet paisagem',
    PreviewDevice.desktop => 'Desktop',
  };

  IconData get icon => switch (this) {
    PreviewDevice.responsive => Icons.fit_screen,
    PreviewDevice.phonePortrait => Icons.phone_iphone,
    PreviewDevice.phoneLandscape => Icons.stay_current_landscape,
    PreviewDevice.tabletPortrait => Icons.tablet_mac,
    PreviewDevice.tabletLandscape => Icons.tablet,
    PreviewDevice.desktop => Icons.desktop_mac_outlined,
  };

  Size? get viewport => switch (this) {
    PreviewDevice.responsive => null,
    PreviewDevice.phonePortrait => const Size(390, 844),
    PreviewDevice.phoneLandscape => const Size(844, 390),
    PreviewDevice.tabletPortrait => const Size(820, 1180),
    PreviewDevice.tabletLandscape => const Size(1180, 820),
    PreviewDevice.desktop => const Size(1440, 900),
  };

  String get dimensions {
    final size = viewport;
    if (size == null) return 'Automático';
    return '${size.width.round()} × ${size.height.round()}';
  }
}
