import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/system_utils.dart';
import '../../../data/providers/search_provider.dart';
import 'clock_widget.dart';
import 'system_widgets.dart';

class WidgetPanel extends ConsumerStatefulWidget {
  const WidgetPanel({super.key});

  @override
  ConsumerState<WidgetPanel> createState() => _WidgetPanelState();
}

class _WidgetPanelState extends ConsumerState<WidgetPanel>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  Map<String, dynamic> _stats = {};
  double _batteryLevel = 100;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppConstants.animationMedium,
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(1, 0),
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
    _loadStats();
  }

  Future<void> _loadStats() async {
    final stats = await SystemUtils.getSystemStats();
    final battery = await SystemUtils.getBatteryLevel();
    if (mounted) {
      setState(() {
        _stats = stats;
        _batteryLevel = battery;
      });
    }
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
      onTap: () {},
      child: Stack(
        children: [
          GestureDetector(
            onTap: () => _close(),
            child: Container(color: Colors.transparent),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Container(
                  width: 340,
                  margin: const EdgeInsets.all(16),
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
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: (isDark ? const Color(0xCC1E1E2E) : const Color(0xCCFFFFFF)),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white.withAlpha(20)),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Widgets',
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
                              const ClockWidget(),
                              const SizedBox(height: 16),
                              const DateWidget(),
                              const SizedBox(height: 16),
                              SystemStatWidget(
                                icon: Icons.battery_std_rounded,
                                label: 'Battery',
                                value: '${_batteryLevel.toStringAsFixed(0)}%',
                                color: _batteryLevel > 20
                                    ? const Color(0xFF4ECDC4)
                                    : const Color(0xFFFF6B6B),
                              ),
                              const SizedBox(height: 12),
                              SystemStatWidget(
                                icon: Icons.memory_rounded,
                                label: 'CPU',
                                value: '${(_stats['cpu'] as double?)?.toStringAsFixed(1) ?? '0.0'}%',
                                color: const Color(0xFF6C63FF),
                              ),
                              const SizedBox(height: 12),
                              SystemStatWidget(
                                icon: Icons.memory_rounded,
                                label: 'RAM',
                                value: '${(_stats['ram'] as double?)?.toStringAsFixed(1) ?? '0.0'}%',
                                color: const Color(0xFFFFD93D),
                              ),
                              const SizedBox(height: 12),
                              SystemStatWidget(
                                icon: Icons.wifi_rounded,
                                label: 'Network',
                                value: 'Connected',
                                color: const Color(0xFF6BCB77),
                              ),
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
        ],
      ),
    );
  }

  void _close() {
    ref.read(isWidgetPanelOpenProvider.notifier).state = false;
  }
}
