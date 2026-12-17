import 'dart:io';

class AppLauncher {
  static Future<bool> launchApp(String executablePath) async {
    try {
      final file = File(executablePath);
      if (!await file.exists()) {
        return false;
      }
      await Process.start(
        executablePath,
        [],
        mode: ProcessStartMode.normal,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> launchShellCommand(String command) async {
    try {
      await Process.start(
        'cmd.exe',
        ['/c', command],
        mode: ProcessStartMode.normal,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<void> shutdown() async {
    await Process.run('shutdown', ['/s', '/t', '0']);
  }

  static Future<void> restart() async {
    await Process.run('shutdown', ['/r', '/t', '0']);
  }

  static Future<void> sleep() async {
    await Process.run('rundll32.exe', ['powrprof.dll,SetSuspendState', '0,1,0']);
  }

  static Future<void> lock() async {
    await Process.run('rundll32.exe', ['user32.dll,LockWorkStation']);
  }

  static Future<bool> screenshot() async {
    try {
      await Process.start(
        'SnippingTool.exe',
        [],
        mode: ProcessStartMode.normal,
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
