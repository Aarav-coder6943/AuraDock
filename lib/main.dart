import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows) {
    await windowManager.ensureInitialized();

    windowManager.waitUntilReadyToShow(
      WindowOptions(
        size: const Size(1920, 1080),
        minimumSize: const Size(800, 600),
        fullScreen: true,
        alwaysOnTop: false,
        title: 'Aura Dock',
        titleBarStyle: TitleBarStyle.hidden,
        center: true,
        backgroundColor: Colors.transparent,
        skipTaskbar: false,
      ),
      () async {
        await windowManager.show();
        await windowManager.focus();
        await windowManager.setFullScreen(true);
      },
    );
  }

  runApp(
    const ProviderScope(
      child: AuraDockApp(),
    ),
  );
}
