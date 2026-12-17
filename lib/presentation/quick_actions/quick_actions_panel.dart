import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/app_launcher.dart';
import '../../data/providers/search_provider.dart';

class QuickActionsPanel extends ConsumerStatefulWidget {
  const QuickActionsPanel({super.key});

  @override
  ConsumerState<QuickActionsPanel> createState() => _QuickActionsPanelState();
}

class _QuickActionsPanelState extends ConsumerState<QuickActionsPanel>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppConstants.animationMedium,
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => _close(),
      child: Container(
        color: Colors.black.withAlpha(80),
        child: Center(
          child: SlideTransition(
            position: _slideAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                width: 400,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(80),
                      blurRadius: 40,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: (isDark ? const Color(0xCC1E1E2E) : const Color(0xCCFFFFFF)),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white.withAlpha(20)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Quick Actions',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                              GestureDetector(
                                onTap: _close,
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withAlpha(15),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    Icons.close_rounded,
                                    size: 18,
                                    color: isDark ? Colors.white54 : Colors.black54,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _buildActionGrid(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _close() {
    ref.read(isQuickActionsOpenProvider.notifier).state = false;
  }

  Widget _buildActionGrid() {
    final actions = [
      _ActionItem(Icons.power_settings_new_rounded, 'Shutdown', Colors.red, () => AppLauncher.shutdown()),
      _ActionItem(Icons.restart_alt_rounded, 'Restart', Colors.orange, () => AppLauncher.restart()),
      _ActionItem(Icons.nightlight_round, 'Sleep', Colors.deepPurple, () => AppLauncher.sleep()),
      _ActionItem(Icons.lock_rounded, 'Lock', Colors.blueGrey, () => AppLauncher.lock()),
      _ActionItem(Icons.screenshot_rounded, 'Screenshot', Colors.teal, () => AppLauncher.screenshot()),
      _ActionItem(Icons.volume_up_rounded, 'Volume', Colors.blue, () {}),
      _ActionItem(Icons.brightness_6_rounded, 'Brightness', Colors.amber, () {}),
      _ActionItem(Icons.wifi_rounded, 'Wi-Fi', Colors.green, () {}),
      _ActionItem(Icons.bluetooth_rounded, 'Bluetooth', Colors.lightBlue, () {}),
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: actions.map((action) {
        return _QuickActionButton(action: action);
      }).toList(),
    );
  }
}

class _ActionItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  _ActionItem(this.icon, this.label, this.color, this.onTap);
}

class _QuickActionButton extends StatefulWidget {
  final _ActionItem action;

  const _QuickActionButton({required this.action});

  @override
  State<_QuickActionButton> createState() => _QuickActionButtonState();
}

class _QuickActionButtonState extends State<_QuickActionButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.action.onTap,
        child: AnimatedContainer(
          duration: AppConstants.animationFast,
          width: 100,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: _isHovered
                ? widget.action.color.withAlpha(25)
                : Colors.white.withAlpha(10),
            borderRadius: BorderRadius.circular(16),
            border: _isHovered
                ? Border.all(color: widget.action.color.withAlpha(40))
                : null,
          ),
          child: Column(
            children: [
              Icon(
                widget.action.icon,
                color: widget.action.color,
                size: 28,
              ),
              const SizedBox(height: 8),
              Text(
                widget.action.label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
