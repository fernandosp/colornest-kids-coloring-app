import 'package:material_ui/material_ui.dart';

enum ColoringThemeId { animals, dinosaurs, vehicles, ocean, space, nature }

class ThemeInfo {
  const ThemeInfo({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.backgroundColor,
  });

  final ColoringThemeId id;
  final String title;
  final IconData icon;
  final Color color;
  final Color backgroundColor;
}

class ColoringPageMeta {
  const ColoringPageMeta({
    required this.id,
    required this.version,
    required this.title,
    required this.theme,
    required this.minAge,
    required this.svgData,
  });

  final String id;
  final int version;
  final String title;
  final ColoringThemeId theme;
  final int minAge;
  final String svgData;
}
