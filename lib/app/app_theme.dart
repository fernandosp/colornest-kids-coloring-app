import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color paperBg = Color(0xFFFFFDF7);
  static const Color surfaceCard = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF1E293B);
  static const Color inkMuted = Color(0xFF64748B);
  static const Color primaryCoral = Color(0xFFFF6B5B);
  static const Color sunnyYellow = Color(0xFFFFD166);
  static const Color mint = Color(0xFF06D6A0);
  static const Color sky = Color(0xFF3B82F6);

  static const List<Color> kidPalette = [
    Color(0xFFFF595E), // Red
    Color(0xFFFF924C), // Orange
    Color(0xFFFFCA3A), // Yellow
    Color(0xFF8AC926), // Lime
    Color(0xFF06D6A0), // Mint
    Color(0xFF1982C4), // Ocean Blue
    Color(0xFF4267AC), // Cobalt
    Color(0xFF6A4C93), // Purple
    Color(0xFFFF70A6), // Pink
    Color(0xFFA0522D), // Brown
    Color(0xFF94A3B8), // Silver Grey
    Color(0xFF1E293B), // Charcoal
  ];

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: paperBg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryCoral,
        surface: paperBg,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: paperBg,
        foregroundColor: ink,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 2,
        shadowColor: const Color(0x14000000),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
    );
  }
}
