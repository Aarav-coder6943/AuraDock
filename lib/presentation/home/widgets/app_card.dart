import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/utils/app_launcher.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../data/models/app_model.dart';
import '../../../data/providers/app_provider.dart';
import '../../../data/providers/settings_provider.dart';

class AppCard extends ConsumerStatefulWidget {
  final AppModel app;
  final double scale;

  const AppCard({
    super.key,
    required this.app,
    this.scale = 1.0,
  });

  @override
  ConsumerState<AppCard> createState() => _AppCardState();
}

class _AppCardState extends ConsumerState<AppCard>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _rippleController;
  late Animation<double> _rippleAnimation;

  @override
  void initState() {
    super.initState();
    _rippleController = AnimationController(
      duration: AppConstants.animationFast,
      vsync: this,
    );
    _rippleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rippleController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _rippleController.dispose();
    super.dispose();
  }

  void _onTap() async {
    _rippleController.forward().then((_) => _rippleController.reverse());
    ref.read(appsProvider.notifier).incrementLaunchCount(widget.app.id);
    await AppLauncher.launchApp(widget.app.executablePath);
  }

  @override
  Widget build(BuildContext context) {
    final cardSize = ref.watch(settingsProvider)['cardSize'] as double;
    final effectiveScale = widget.scale * cardSize;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final categoryColors = {
      'Development': const Color(0xFF4ECDC4),
      'AI': const Color(0xFF845EC2),
      'Design': const Color(0xFFFF6F91),
      'School': const Color(0xFFFFD93D),
      'Games': const Color(0xFFFF6B6B),
      'Media': const Color(0xFF4D96FF),
      'Utilities': const Color(0xFF6BCB77),
    };
    final catColor = categoryColors[widget.app.category] ?? const Color(0xFF6C63FF);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: _onTap,
        child: AnimatedScale(
          scale: _isHovered ? 1.05 : 1.0,
          duration: AppConstants.animationFast,
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: AppConstants.animationFast,
            width: AppConstants.cardMinWidth * effectiveScale,
            height: AppConstants.cardMinHeight * effectiveScale,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
              boxShadow: [
                BoxShadow(
                  color: _isHovered
                      ? catColor.withAlpha(60)
                      : Colors.black.withAlpha(20),
                  blurRadius: _isHovered ? 30 : 15,
                  offset: const Offset(0, 8),
                  spreadRadius: _isHovered ? 2 : 0,
                ),
              ],
            ),
            child: Stack(
              children: [
                GlassCard(
                  borderRadius: AppConstants.cardBorderRadius,
                  blurSigma: ThemeConstants.glassBlurSigma,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 56 * effectiveScale,
                        height: 56 * effectiveScale,
                        decoration: BoxDecoration(
                          color: catColor.withAlpha(30),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          widget.app.icon,
                          size: 28 * effectiveScale,
                          color: catColor,
                        ),
                      ),
                      SizedBox(height: 12 * effectiveScale),
                      Text(
                        widget.app.name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13 * effectiveScale,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : Colors.black87,
                          letterSpacing: -0.2,
                        ),
                      ),
                      if (widget.app.category != 'Utilities')
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: catColor.withAlpha(20),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              widget.app.category,
                              style: TextStyle(
                                fontSize: 10 * effectiveScale,
                                color: catColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (_isHovered)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black.withAlpha(30),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.open_in_new_rounded,
                        size: 14,
                        color: Colors.white.withAlpha(180),
                      ),
                    ),
                  ),
                AnimatedBuilder(
                  animation: _rippleAnimation,
                  builder: (context, child) {
                    return _rippleAnimation.value > 0
                        ? Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  AppConstants.cardBorderRadius,
                                ),
                                color: Colors.white.withAlpha(
                                  (20 * (1 - _rippleAnimation.value)).toInt(),
                                ),
                              ),
                            ),
                          )
                        : const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
