import 'package:flutter/material.dart';

import 'data/project_store.dart';
import 'home/home_page.dart';

class FolioApp extends StatelessWidget {
  FolioApp({super.key, ProjectStore? store}) : store = store ?? _shared;

  final ProjectStore store;

  static final ProjectStore _shared = ProjectStore();

  static const _cream = Color(0xFFE8E0D4);
  static const _bg = Color(0xFF0C0B0A);

  @override
  Widget build(BuildContext context) {
    final base = ColorScheme.fromSeed(
      seedColor: const Color(0xFFC9A227),
      brightness: Brightness.dark,
    );
    return MaterialApp(
      title: 'Folio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _bg,
        colorScheme: base.copyWith(
          surface: const Color(0xFF161412),
          primary: _cream,
          onPrimary: _bg,
          secondary: const Color(0xFFC9A227),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _bg,
          foregroundColor: _cream,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF181614),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: _cream.withValues(alpha: 0.08)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1A1816),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      home: HomePage(store: store),
    );
  }
}
