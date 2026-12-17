import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  static const String appName = 'Aura Dock';
  static const String version = '1.0.0';

  static const double cardBorderRadius = 20.0;
  static const double dockBorderRadius = 28.0;
  static const double widgetBorderRadius = 16.0;
  static const double panelBorderRadius = 24.0;

  static const double cardMinWidth = 140.0;
  static const double cardMaxWidth = 200.0;
  static const double cardMinHeight = 160.0;
  static const double cardMaxHeight = 220.0;

  static const double dockHeight = 72.0;
  static const double dockIconSize = 48.0;
  static const double dockExpandedIconSize = 56.0;

  static const EdgeInsets cardPadding = EdgeInsets.all(16.0);
  static const EdgeInsets dockPadding = EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0);

  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationMedium = Duration(milliseconds: 350);
  static const Duration animationSlow = Duration(milliseconds: 500);

  static const springFast = SpringDescription(
    mass: 1.0,
    stiffness: 300.0,
    damping: 20.0,
  );
  static const springSlow = SpringDescription(
    mass: 1.0,
    stiffness: 200.0,
    damping: 25.0,
  );

  static const List<Color> accentColors = [
    Color(0xFF6C63FF),
    Color(0xFFFF6B6B),
    Color(0xFF4ECDC4),
    Color(0xFFFFD93D),
    Color(0xFF6BCB77),
    Color(0xFF4D96FF),
    Color(0xFFFF6F91),
    Color(0xFF845EC2),
  ];

  static const List<String> defaultCategories = [
    'All',
    'Development',
    'AI',
    'Design',
    'School',
    'Games',
    'Media',
    'Utilities',
  ];

  static const List<String> defaultQuickApps = [
    'Code',
    'Terminal',
    'Browser',
    'Spotify',
    'Settings',
  ];
}
