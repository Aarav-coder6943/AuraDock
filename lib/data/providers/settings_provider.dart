import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';
import 'app_provider.dart';

class SettingsNotifier extends StateNotifier<Map<String, dynamic>> {
  final StorageService _storage;

  SettingsNotifier(this._storage)
      : super({
          'cardSize': 1.0,
          'accentColor': const Color(0xFF6C63FF),
          'wallpaper': null,
          'autoHide': false,
          'alwaysOnTop': false,
          'gestureNav': true,
          'animationsEnabled': true,
          'notificationCenter': true,
          'clipboardHistory': true,
        }) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    state = {
      ...state,
      'cardSize': await _storage.loadCardSize(),
      'accentColor': await _storage.loadAccentColor(),
      'wallpaper': await _storage.loadWallpaper(),
    };
  }

  Future<void> setCardSize(double size) async {
    state = {...state, 'cardSize': size};
    await _storage.saveCardSize(size);
  }

  Future<void> setAccentColor(Color color) async {
    state = {...state, 'accentColor': color};
    await _storage.saveAccentColor(color);
  }

  Future<void> setWallpaper(String? path) async {
    state = {...state, 'wallpaper': path};
    if (path != null) {
      await _storage.saveWallpaper(path);
    }
  }

  void setAutoHide(bool value) => state = {...state, 'autoHide': value};
  void setAlwaysOnTop(bool value) =>
      state = {...state, 'alwaysOnTop': value};
  void setGestureNav(bool value) =>
      state = {...state, 'gestureNav': value};
  void setAnimationsEnabled(bool value) =>
      state = {...state, 'animationsEnabled': value};
  void setNotificationCenter(bool value) =>
      state = {...state, 'notificationCenter': value};
  void setClipboardHistory(bool value) =>
      state = {...state, 'clipboardHistory': value};
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, Map<String, dynamic>>((ref) {
  return SettingsNotifier(ref.watch(storageServiceProvider));
});
