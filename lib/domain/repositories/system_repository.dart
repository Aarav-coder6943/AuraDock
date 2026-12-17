import '../../core/utils/app_launcher.dart';
import '../../core/utils/system_utils.dart';

class SystemRepository {
  Future<Map<String, dynamic>> getStats() => SystemUtils.getSystemStats();
  Future<double> getBattery() => SystemUtils.getBatteryLevel();

  Future<bool> shutdown() => AppLauncher.shutdown().then((_) => true);
  Future<bool> restart() => AppLauncher.restart().then((_) => true);
  Future<bool> sleep() => AppLauncher.sleep().then((_) => true);
  Future<bool> lock() => AppLauncher.lock().then((_) => true);
  Future<bool> screenshot() => AppLauncher.screenshot();

  Future<bool> launchApp(String path) => AppLauncher.launchApp(path);
}
