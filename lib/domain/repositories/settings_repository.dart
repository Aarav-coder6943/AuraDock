import 'package:flutter/material.dart';
import '../../data/models/theme_model.dart';
import '../../data/services/storage_service.dart';

class SettingsRepository {
  final StorageService _storage;

  SettingsRepository(this._storage);

  Future<ThemeType> getTheme() => _storage.loadTheme();
  Future<void> setTheme(ThemeType theme) => _storage.saveTheme(theme);

  Future<Color> getAccentColor() => _storage.loadAccentColor();
  Future<void> setAccentColor(Color color) => _storage.saveAccentColor(color);

  Future<double> getCardSize() => _storage.loadCardSize();
  Future<void> setCardSize(double size) => _storage.saveCardSize(size);

  Future<String?> getWallpaper() => _storage.loadWallpaper();
  Future<void> setWallpaper(String path) => _storage.saveWallpaper(path);
}
