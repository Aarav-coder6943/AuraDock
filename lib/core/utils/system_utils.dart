import 'dart:io';

class SystemUtils {
  static Future<Map<String, dynamic>> getSystemStats() async {
    try {
      final result = await Process.run('wmic', [
        'cpu',
        'get',
        'loadpercentage',
        '/format:csv',
      ]);
      final cpuLine = result.stdout.toString().trim().split('\n').lastWhere(
            (l) => l.isNotEmpty,
            orElse: () => '',
          );
      final cpuPercent = double.tryParse(
            cpuLine.split(',').last.trim(),
          ) ??
          0.0;

      final mem = await Process.run('wmic', [
        'OS',
        'get',
        'TotalVisibleMemorySize,FreePhysicalMemory',
        '/format:csv',
      ]);
      final memLine = mem.stdout.toString().trim().split('\n').lastWhere(
            (l) => l.isNotEmpty,
            orElse: () => '',
          );
      final memParts = memLine.split(',');
      final totalMem = double.tryParse(memParts[memParts.length - 2]) ?? 1;
      final freeMem = double.tryParse(memParts.last) ?? 0;
      final usedMem = totalMem - freeMem;
      final ramPercent = (usedMem / totalMem * 100);

      return {
        'cpu': cpuPercent,
        'ram': ramPercent,
        'cpuRaw': cpuPercent,
        'ramRaw': ramPercent,
        'totalMemGB': (totalMem / 1024 / 1024),
        'usedMemGB': (usedMem / 1024 / 1024),
      };
    } catch (e) {
      return {'cpu': 0.0, 'ram': 0.0, 'cpuRaw': 0.0, 'ramRaw': 0.0};
    }
  }

  static Future<double> getBatteryLevel() async {
    try {
      final result = await Process.run(
        'wmic',
        ['path', 'Win32_Battery', 'get', 'EstimatedChargeRemaining'],
      );
      final lines = result.stdout.toString().trim().split('\n');
      for (final line in lines) {
        final trimmed = line.trim();
        final level = double.tryParse(trimmed);
        if (level != null) return level;
      }
    } catch (_) {}
    return 100.0;
  }

  static Future<bool> getBatteryCharging() async {
    try {
      final result = await Process.run(
        'wmic',
        ['path', 'Win32_Battery', 'get', 'BatteryStatus'],
      );
      final lines = result.stdout.toString().trim().split('\n');
      for (final line in lines) {
        final trimmed = line.trim();
        final status = int.tryParse(trimmed);
        if (status != null) return status == 2;
      }
    } catch (_) {}
    return true;
  }

  static Future<int> getWifiStrength() async {
    try {
      final result = await Process.run(
        'netsh',
        ['wlan', 'show', 'interfaces'],
      );
      final lines = result.stdout.toString().split('\n');
      for (final line in lines) {
        if (line.contains('Signal')) {
          final percent = line.split(':').last.trim().replaceAll('%', '').trim();
          return int.tryParse(percent) ?? 0;
        }
      }
    } catch (_) {}
    return 0;
  }

  static Future<Map<String, String>> getNetworkStats() async {
    try {
      final result = await Process.run(
        'wmic',
        ['path', 'Win32_NetworkAdapter', 'where', 'NetEnabled=true', 'get', 'Speed'],
      );
      final lines = result.stdout.toString().trim().split('\n');
      if (lines.length > 1) {
        final speed = lines[1].trim();
        return {
          'download': _formatBytes(double.tryParse(speed) ?? 0),
          'upload': 'Active',
        };
      }
    } catch (_) {}
    return {'download': '-- MB/s', 'upload': 'Active'};
  }

  static String _formatBytes(double bytes) {
    if (bytes < 1024) return '${bytes.toStringAsFixed(0)} B/s';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB/s';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB/s';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB/s';
  }
}
