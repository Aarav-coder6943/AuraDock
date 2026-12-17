import '../../data/models/app_model.dart';
import '../../data/services/storage_service.dart';

class AppRepository {
  final StorageService _storage;

  AppRepository(this._storage);

  Future<List<AppModel>> getApps() => _storage.loadApps();

  Future<void> saveApps(List<AppModel> apps) => _storage.saveApps(apps);

  Future<void> addApp(AppModel app) async {
    final apps = await getApps();
    apps.add(app);
    await saveApps(apps);
  }

  Future<void> removeApp(String id) async {
    final apps = await getApps();
    apps.removeWhere((a) => a.id == id);
    await saveApps(apps);
  }

  Future<void> updateApp(AppModel updated) async {
    final apps = await getApps();
    final index = apps.indexWhere((a) => a.id == updated.id);
    if (index != -1) {
      apps[index] = updated;
      await saveApps(apps);
    }
  }
}
