import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/utils/app_launcher.dart';
import '../../../data/providers/app_provider.dart';

class Dock extends ConsumerStatefulWidget {
  const Dock({super.key});

  @override
  ConsumerState<Dock> createState() => _DockState();
}

class _DockState extends ConsumerState<Dock> {
  int? _hoveredIndex;

  @override
  Widget build(BuildContext context) {
    final pinnedApps = ref.watch(pinnedAppsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (pinnedApps.isEmpty) return const SizedBox.shrink();

    return Container(
      height: AppConstants.dockHeight + 16,
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.dockBorderRadius),
        boxShadow: [
          BoxShadow(
            color: isDark ? ThemeConstants.shadowDark : ThemeConstants.shadowLight,
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.dockBorderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: ThemeConstants.lightBlurSigma,
            sigmaY: ThemeConstants.lightBlurSigma,
          ),
          child: Container(
            padding: AppConstants.dockPadding,
            decoration: BoxDecoration(
              color: isDark
                  ? ThemeConstants.glassDark.withAlpha(180)
                  : ThemeConstants.glassLight.withAlpha(200),
              borderRadius: BorderRadius.circular(AppConstants.dockBorderRadius),
              border: Border.all(
                color: Colors.white.withAlpha(20),
                width: 0.5,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(pinnedApps.length, (index) {
                final app = pinnedApps[index];
                final isHovered = _hoveredIndex == index;

                return Padding(
                  key: ValueKey(app.id),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: MouseRegion(
                    onEnter: (_) => setState(() => _hoveredIndex = index),
                    onExit: (_) => setState(() => _hoveredIndex = null),
                    child: GestureDetector(
                      onTap: () => AppLauncher.launchApp(app.executablePath),
                      child: AnimatedContainer(
                        duration: AppConstants.animationFast,
                        curve: Curves.easeOutBack,
                        width: isHovered
                            ? AppConstants.dockExpandedIconSize
                            : AppConstants.dockIconSize,
                        height: isHovered
                            ? AppConstants.dockExpandedIconSize
                            : AppConstants.dockIconSize,
                        decoration: BoxDecoration(
                          color: isHovered
                              ? Colors.white.withAlpha(20)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              app.icon,
                              size: isHovered ? 28 : 24,
                              color: Colors.white.withAlpha(
                                isHovered ? 255 : 200,
                              ),
                            ),
                            if (isHovered)
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  app.name,
                                  style: const TextStyle(
                                    fontSize: 8,
                                    color: Colors.white70,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
