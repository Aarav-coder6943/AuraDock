import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/theme_model.dart';
import '../services/storage_service.dart';
import 'app_provider.dart';

final storageServiceThemeProvider = Provider<StorageService>((ref) {
  return ref.watch(storageServiceProvider);
});

class ThemeNotifier extends StateNotifier<ThemeModel> {
  final StorageService _storage;

  ThemeNotifier(this._storage) : super(ThemeModel.themes[0]) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final themeType = await _storage.loadTheme();
    state = ThemeModel.themes.firstWhere(
      (t) => t.type == themeType,
      orElse: () => ThemeModel.themes[0],
    );
  }

  Future<void> setTheme(ThemeType type) async {
    state = ThemeModel.themes.firstWhere((t) => t.type == type);
    await _storage.saveTheme(type);
  }

  ThemeData get themeData {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: state.primaryColor,
      brightness: state.brightness,
      surface: state.surfaceColor,
    );

    return ThemeData.from(
      colorScheme: colorScheme,
      useMaterial3: true,
    ).copyWith(
      scaffoldBackgroundColor: state.backgroundColor,
      cardTheme: CardThemeData(
        color: state.surfaceColor?.withAlpha(200),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.5,
        ),
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.5,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeModel>((ref) {
  return ThemeNotifier(ref.watch(storageServiceProvider));
});

final themeDataProvider = Provider<ThemeData>((ref) {
  return ref.watch(themeProvider.notifier).themeData;
});
