import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../data/providers/search_provider.dart';
import '../../data/providers/settings_provider.dart';
import 'widgets/app_grid.dart';
import 'widgets/category_tabs.dart';
import 'widgets/dock.dart';
import '../search/search_overlay.dart';
import '../widgets/widget_panels/widget_panel.dart';
import '../quick_actions/quick_actions_panel.dart';
import '../ai/ai_panel.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: AppConstants.animationMedium,
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _onSettingsTap() {
    Navigator.of(context).push(
      PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                        const SettingsScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: AppConstants.animationMedium,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSearchOpen = ref.watch(isSearchOpenProvider);
    final isMinimized = ref.watch(isLauncherMinimizedProvider);
    final isAiOpen = ref.watch(isAiPanelOpenProvider);
    final isWidgetOpen = ref.watch(isWidgetPanelOpenProvider);
    final isQuickActionsOpen = ref.watch(isQuickActionsOpenProvider);
    final wallpaper = ref.watch(settingsProvider)['wallpaper'] as String?;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isMinimized) {
      return const FloatingLauncherButton();
    }

    return Stack(
      children: [
        _buildBackground(wallpaper, isDark),
        FadeTransition(
          opacity: _fadeAnimation,
          child: SafeArea(
            child: Column(
              children: [
                _buildTopBar(context),
                const SizedBox(height: 16),
                const CategoryTabs(),
                const SizedBox(height: 16),
                const Expanded(child: AppGrid()),
                const Dock(),
              ],
            ),
          ),
        ),
        if (isSearchOpen) const SearchOverlay(),
        if (isAiOpen) const AIPanel(),
        if (isWidgetOpen) const WidgetPanel(),
        if (isQuickActionsOpen) const QuickActionsPanel(),
      ],
    );
  }

  Widget _buildBackground(String? wallpaper, bool isDark) {
    if (wallpaper != null) {
      return Image.file(
        File(wallpaper),
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      );
    }
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF0D0D1A),
                  const Color(0xFF1A1A2E),
                  const Color(0xFF16213E),
                ]
              : [
                  const Color(0xFFF5F7FA),
                  const Color(0xFFE4E9F0),
                ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: Row(
        children: [
          Text(
            'Aura',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : Colors.black87,
              letterSpacing: -1,
            ),
          ),
          const Spacer(),
          _buildIconButton(context, Icons.widgets_outlined, 'Widgets', () {
            ref.read(isWidgetPanelOpenProvider.notifier).state = true;
          }),
          const SizedBox(width: 8),
          _buildIconButton(context, Icons.auto_awesome_rounded, 'AI', () {
            ref.read(isAiPanelOpenProvider.notifier).state = true;
          }),
          const SizedBox(width: 8),
          _buildIconButton(context, Icons.flash_on_rounded, 'Actions', () {
            ref.read(isQuickActionsOpenProvider.notifier).state = true;
          }),
          const SizedBox(width: 8),
          _buildIconButton(context, Icons.search_rounded, 'Search', () {
            ref.read(isSearchOpenProvider.notifier).state = true;
          }),
          const SizedBox(width: 8),
          _buildIconButton(context, Icons.settings_rounded, 'Settings', _onSettingsTap),
        ],
      ),
    );
  }

  Widget _buildIconButton(BuildContext context, IconData icon, String tooltip, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: (isDark ? Colors.white : Colors.black).withAlpha(10),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 20,
            color: isDark ? Colors.white70 : Colors.black54,
          ),
        ),
      ),
    );
  }
}

class FloatingLauncherButton extends ConsumerWidget {
  const FloatingLauncherButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Positioned(
      right: 16,
      bottom: 16,
      child: GestureDetector(
        onTap: () {
          ref.read(isLauncherMinimizedProvider.notifier).state = false;
        },
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF6C63FF),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C63FF).withAlpha(80),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            Icons.dock_rounded,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
    );
  }
}
