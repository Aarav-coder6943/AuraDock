import 'package:flutter/material.dart';

class ThemeConstants {
  ThemeConstants._();

  static const Color glassLight = Color(0xCCFFFFFF);
  static const Color glassDark = Color(0xCC1E1E2E);
  static const Color glassAmoled = Color(0xCC000000);
  static const Color glassTransparent = Color(0x40FFFFFF);

  static const Color blurLight = Color(0x80FFFFFF);
  static const Color blurDark = Color(0x801E1E2E);

  static const double glassBlurSigma = 20.0;
  static const double lightBlurSigma = 10.0;

  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowDark = Color(0x40000000);
  static const Color shadowAmoled = Color(0x80000000);

  static const Color shimmerLight = Color(0x3DFFFFFF);
  static const Color shimmerDark = Color(0x3DFFFFFF);

  static const double cardElevation = 8.0;
  static const double dockElevation = 16.0;
  static const double modalElevation = 24.0;

  static const double textSmall = 12.0;
  static const double textBody = 14.0;
  static const double textLarge = 16.0;
  static const double textTitle = 20.0;
  static const double textHeader = 28.0;
  static const double textDisplay = 48.0;

  static const List<String> fontFamilies = [
    'Inter',
    'SF Pro',
    'SF Pro Display',
    'Poppins',
    'System',
  ];
}
