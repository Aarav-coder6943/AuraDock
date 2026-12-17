import 'dart:io';
import 'package:flutter/foundation.dart';

class AppDiscoveryService {
  static Future<List<Map<String, String>>> discoverInstalledApps() async {
    final apps = <Map<String, String>>[];
    try {
      final startMenu = Directory(
        'C:\\ProgramData\\Microsoft\\Windows\\Start Menu\\Programs',
      );
      if (await startMenu.exists()) {
        await _scanDirectory(startMenu, apps, 0);
      }
      final userStartMenu = Directory(
        '${Platform.environment['APPDATA']}\\Microsoft\\Windows\\Start Menu\\Programs',
      );
      if (await userStartMenu.exists()) {
        await _scanDirectory(userStartMenu, apps, 0);
      }
    } catch (e) {
      debugPrint('App discovery error: $e');
    }
    return apps;
  }

  static Future<void> _scanDirectory(
    Directory dir,
    List<Map<String, String>> apps,
    int depth,
  ) async {
    if (depth > 3) return;
    try {
      await for (final entity in dir.list()) {
        if (entity is File && entity.path.endsWith('.lnk')) {
          final name = entity.uri.pathSegments.last.replaceAll('.lnk', '');
          if (!name.contains('Uninstall') && !name.contains('Help')) {
            apps.add({
              'name': name,
              'path': entity.path,
            });
          }
        } else if (entity is Directory) {
          await _scanDirectory(entity, apps, depth + 1);
        }
      }
    } catch (_) {}
  }
}
