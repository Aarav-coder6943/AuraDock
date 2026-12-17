import 'dart:async';
import '../../core/utils/system_utils.dart';

class SystemService {
  StreamController<Map<String, dynamic>>? _statsController;
  Timer? _statsTimer;

  Stream<Map<String, dynamic>> get statsStream {
    _statsController ??= StreamController<Map<String, dynamic>>.broadcast();
    _startPolling();
    return _statsController!.stream;
  }

  void _startPolling() {
    _statsTimer?.cancel();
    _statsTimer = Timer.periodic(const Duration(seconds: 2), (_) => _updateStats());
    _updateStats();
  }

  Future<void> _updateStats() async {
    final stats = await SystemUtils.getSystemStats();
    _statsController?.add(stats);
  }

  StreamController<double>? _batteryController;
  Timer? _batteryTimer;

  Stream<double> get batteryStream {
    _batteryController ??= StreamController<double>.broadcast();
    _startBatteryPolling();
    return _batteryController!.stream;
  }

  void _startBatteryPolling() {
    _batteryTimer?.cancel();
    _batteryTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _updateBattery(),
    );
    _updateBattery();
  }

  Future<void> _updateBattery() async {
    final level = await SystemUtils.getBatteryLevel();
    _batteryController?.add(level);
  }

  void dispose() {
    _statsTimer?.cancel();
    _batteryTimer?.cancel();
    _statsController?.close();
    _batteryController?.close();
  }
}
