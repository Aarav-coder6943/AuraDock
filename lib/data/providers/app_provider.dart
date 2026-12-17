import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/app_model.dart';
import '../services/storage_service.dart';

final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

class AppsNotifier extends StateNotifier<List<AppModel>> {
  final StorageService _storage;

  AppsNotifier(this._storage) : super([]) {
    _loadApps();
  }

  Future<void> _loadApps() async {
    state = await _storage.loadApps();
  }

  Future<void> addApp(AppModel app) async {
    state = [...state, app];
    await _storage.saveApps(state);
  }

  Future<void> updateApp(AppModel app) async {
    state = state.map((a) => a.id == app.id ? app : a).toList();
    await _storage.saveApps(state);
  }

  Future<void> removeApp(String id) async {
    state = state.where((a) => a.id != id).toList();
    await _storage.saveApps(state);
  }

  Future<void> toggleFavorite(String id) async {
    state = state.map((a) {
      if (a.id == id) return a.copyWith(isFavorite: !a.isFavorite);
      return a;
    }).toList();
    await _storage.saveApps(state);
  }

  Future<void> togglePinned(String id) async {
    state = state.map((a) {
      if (a.id == id) return a.copyWith(isPinned: !a.isPinned);
      return a;
    }).toList();
    await _storage.saveApps(state);
  }

  Future<void> incrementLaunchCount(String id) async {
    state = state.map((a) {
      if (a.id == id) return a.copyWith(launchCount: a.launchCount + 1);
      return a;
    }).toList();
    await _storage.saveApps(state);
  }

  Future<void> reorderApps(int oldIndex, int newIndex) async {
    final list = [...state];
    final item = list.removeAt(oldIndex);
    list.insert(newIndex, item);
    state = list;
    await _storage.saveApps(state);
  }

  Future<void> setCategory(String id, String category) async {
    state = state.map((a) {
      if (a.id == id) return a.copyWith(category: category);
      return a;
    }).toList();
    await _storage.saveApps(state);
  }

  List<AppModel> get favorites => state.where((a) => a.isFavorite).toList();
  List<AppModel> get pinned => state.where((a) => a.isPinned).toList();
}

final appsProvider = StateNotifierProvider<AppsNotifier, List<AppModel>>((ref) {
  return AppsNotifier(ref.watch(storageServiceProvider));
});

final pinnedAppsProvider = Provider<List<AppModel>>((ref) {
  return ref.watch(appsProvider).where((a) => a.isPinned).toList();
});

final favoriteAppsProvider = Provider<List<AppModel>>((ref) {
  return ref.watch(appsProvider).where((a) => a.isFavorite).toList();
});

final filteredAppsProvider = Provider.family<List<AppModel>, String>((ref, category) {
  final apps = ref.watch(appsProvider);
  if (category == 'All') return apps;
  return apps.where((a) => a.category == category).toList();
});

final searchResultsProvider = Provider.family<List<AppModel>, String>((ref, query) {
  if (query.isEmpty) return ref.watch(appsProvider);
  final lower = query.toLowerCase();
  return ref.watch(appsProvider).where((a) {
    return a.name.toLowerCase().contains(lower) ||
        a.category.toLowerCase().contains(lower);
  }).toList();
});
