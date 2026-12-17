import 'package:flutter/material.dart';

enum ThemeType {
  dark,
  light,
  amoled,
  transparent,
  cyber,
  nothing,
  glass,
  material3,
}

class ThemeModel {
  final ThemeType type;
  final String name;
  final Color primaryColor;
  final Color? secondaryColor;
  final Color? surfaceColor;
  final Color? backgroundColor;
  final Brightness brightness;

  const ThemeModel({
    required this.type,
    required this.name,
    required this.primaryColor,
    this.secondaryColor,
    this.surfaceColor,
    this.backgroundColor,
    required this.brightness,
  });

  static const List<ThemeModel> themes = [
    ThemeModel(
      type: ThemeType.dark,
      name: 'Dark',
      primaryColor: Color(0xFF6C63FF),
      secondaryColor: Color(0xFF4ECDC4),
      brightness: Brightness.dark,
    ),
    ThemeModel(
      type: ThemeType.light,
      name: 'Light',
      primaryColor: Color(0xFF6C63FF),
      secondaryColor: Color(0xFF4ECDC4),
      brightness: Brightness.light,
    ),
    ThemeModel(
      type: ThemeType.amoled,
      name: 'AMOLED',
      primaryColor: Color(0xFF6C63FF),
      secondaryColor: Color(0xFF00FF88),
      surfaceColor: Color(0xFF000000),
      backgroundColor: Color(0xFF000000),
      brightness: Brightness.dark,
    ),
    ThemeModel(
      type: ThemeType.transparent,
      name: 'Transparent',
      primaryColor: Color(0xCCFFFFFF),
      secondaryColor: Color(0xCC4ECDC4),
      surfaceColor: Color(0x40FFFFFF),
      backgroundColor: Color(0x00FFFFFF),
      brightness: Brightness.dark,
    ),
    ThemeModel(
      type: ThemeType.cyber,
      name: 'Cyber',
      primaryColor: Color(0xFF00FF88),
      secondaryColor: Color(0xFF00CCFF),
      brightness: Brightness.dark,
    ),
    ThemeModel(
      type: ThemeType.nothing,
      name: 'Nothing',
      primaryColor: Color(0xFFFFFFFF),
      secondaryColor: Color(0xFFAAAAAA),
      brightness: Brightness.dark,
    ),
    ThemeModel(
      type: ThemeType.glass,
      name: 'Glass',
      primaryColor: Color(0xCCFFFFFF),
      secondaryColor: Color(0xCC4ECDC4),
      brightness: Brightness.dark,
    ),
    ThemeModel(
      type: ThemeType.material3,
      name: 'Material 3',
      primaryColor: Color(0xFF6C63FF),
      secondaryColor: Color(0xFF4ECDC4),
      brightness: Brightness.dark,
    ),
  ];
}
