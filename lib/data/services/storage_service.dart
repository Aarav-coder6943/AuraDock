import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/app_model.dart';
import '../models/widget_model.dart';
import '../models/theme_model.dart';

class StorageService {
  static const _appsKey = 'aura_apps';
  static const _themeKey = 'aura_theme';
  static const _widgetsKey = 'aura_widgets';
  static const _wallpaperKey = 'aura_wallpaper';
  static const _accentColorKey = 'aura_accent';
  static const _cardSizeKey = 'aura_card_size';

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<List<AppModel>> loadApps() async {
    final json = _prefs.getString(_appsKey);
    if (json == null) return _defaultApps();
    final list = jsonDecode(json) as List;
    return list.map((e) => AppModel.fromJson(e)).toList();
  }

  Future<void> saveApps(List<AppModel> apps) async {
    final json = jsonEncode(apps.map((a) => a.toJson()).toList());
    await _prefs.setString(_appsKey, json);
  }

  Future<ThemeType> loadTheme() async {
    final index = _prefs.getInt(_themeKey) ?? 0;
    return ThemeType.values[index];
  }

  Future<void> saveTheme(ThemeType theme) async {
    await _prefs.setInt(_themeKey, theme.index);
  }

  Future<List<WidgetModel>> loadWidgets() async {
    final json = _prefs.getString(_widgetsKey);
    if (json == null) return [];
    final list = jsonDecode(json) as List;
    return list.map((e) => WidgetModel.fromJson(e)).toList();
  }

  Future<void> saveWidgets(List<WidgetModel> widgets) async {
    final json = jsonEncode(widgets.map((w) => w.toJson()).toList());
    await _prefs.setString(_widgetsKey, json);
  }

  Future<String?> loadWallpaper() async {
    return _prefs.getString(_wallpaperKey);
  }

  Future<void> saveWallpaper(String path) async {
    await _prefs.setString(_wallpaperKey, path);
  }

  Future<Color> loadAccentColor() async {
    final value = _prefs.getInt(_accentColorKey);
    if (value == null) return const Color(0xFF6C63FF);
    return Color(value);
  }

  Future<void> saveAccentColor(Color color) async {
    await _prefs.setInt(_accentColorKey, color.toARGB32());
  }

  Future<double> loadCardSize() async {
    return _prefs.getDouble(_cardSizeKey) ?? 1.0;
  }

  Future<void> saveCardSize(double size) async {
    await _prefs.setDouble(_cardSizeKey, size);
  }

  List<AppModel> _defaultApps() {
    return [
      AppModel.create(
        name: 'Visual Studio Code',
        executablePath: 'code',
        icon: Icons.code_rounded,
        category: 'Development',
        sortOrder: 0,
        isPinned: true,
      ),
      AppModel.create(
        name: 'Google Chrome',
        executablePath: 'chrome',
        icon: Icons.language_rounded,
        category: 'Utilities',
        sortOrder: 1,
        isPinned: true,
      ),
      AppModel.create(
        name: 'Spotify',
        executablePath: 'spotify',
        icon: Icons.music_note_rounded,
        category: 'Media',
        sortOrder: 2,
        isPinned: true,
      ),
      AppModel.create(
        name: 'Terminal',
        executablePath: 'cmd',
        icon: Icons.terminal_rounded,
        category: 'Development',
        sortOrder: 3,
        isPinned: true,
      ),
      AppModel.create(
        name: 'File Explorer',
        executablePath: 'explorer',
        icon: Icons.folder_rounded,
        category: 'Utilities',
        sortOrder: 4,
      ),
      AppModel.create(
        name: 'Android Studio',
        executablePath: 'studio64',
        icon: Icons.android_rounded,
        category: 'Development',
        sortOrder: 5,
      ),
      AppModel.create(
        name: 'Figma',
        executablePath: 'figma',
        icon: Icons.design_services_rounded,
        category: 'Design',
        sortOrder: 6,
      ),
      AppModel.create(
        name: 'Notion',
        executablePath: 'notion',
        icon: Icons.article_rounded,
        category: 'School',
        sortOrder: 7,
      ),
      AppModel.create(
        name: 'Discord',
        executablePath: 'discord',
        icon: Icons.headset_mic_rounded,
        category: 'Utilities',
        sortOrder: 8,
      ),
      AppModel.create(
        name: 'Calculator',
        executablePath: 'calc',
        icon: Icons.calculate_rounded,
        category: 'Utilities',
        sortOrder: 9,
      ),
      AppModel.create(
        name: 'Settings',
        executablePath: 'ms-settings:',
        icon: Icons.settings_rounded,
        category: 'Utilities',
        sortOrder: 10,
      ),
    ];
  }
}
