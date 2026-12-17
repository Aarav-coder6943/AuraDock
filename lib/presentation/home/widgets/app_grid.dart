import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/providers/app_provider.dart';
import '../../../data/providers/search_provider.dart';
import 'app_card.dart';

class AppGrid extends ConsumerWidget {
  const AppGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = ref.watch(selectedCategoryProvider);
    final apps = ref.watch(filteredAppsProvider(category));
    final width = MediaQuery.of(context).size.width;

    final crossAxisCount = (width / 180).floor().clamp(3, 8);
    final childAspectRatio = 0.85;

    if (apps.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.apps_outage_rounded,
              size: 64,
              color: Colors.white.withAlpha(60),
            ),
            const SizedBox(height: 16),
            Text(
              'No apps found',
              style: TextStyle(
                fontSize: 20,
                color: Colors.white.withAlpha(120),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Add apps in settings to get started',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withAlpha(60),
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: childAspectRatio,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: apps.length,
        itemBuilder: (context, index) {
          return AppCard(
            app: apps[index],
            scale: 1.0,
          );
        },
      ),
    );
  }
}
