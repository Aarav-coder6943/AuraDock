import 'package:flutter_riverpod/flutter_riverpod.dart';

final isSearchOpenProvider = StateProvider<bool>((ref) => false);

final searchQueryProvider = StateProvider<String>((ref) => '');

final selectedCategoryProvider = StateProvider<String>((ref) => 'All');

final isDockVisibleProvider = StateProvider<bool>((ref) => true);

final isLauncherMinimizedProvider = StateProvider<bool>((ref) => false);

final isAiPanelOpenProvider = StateProvider<bool>((ref) => false);

final isWidgetPanelOpenProvider = StateProvider<bool>((ref) => false);

final isQuickActionsOpenProvider = StateProvider<bool>((ref) => false);
