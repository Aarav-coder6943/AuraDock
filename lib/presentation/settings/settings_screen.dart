import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../data/providers/app_provider.dart';
import '../../data/providers/settings_provider.dart';
import '../theme/theme_screen.dart';
import '../edit_app/edit_app_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardSize = ref.watch(settingsProvider)['cardSize'] as double;
    final accentColor = ref.watch(settingsProvider)['accentColor'] as Color;
    final apps = ref.watch(appsProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [const Color(0xFF0D0D1A), const Color(0xFF1A1A2E)]
                : [const Color(0xFFF5F7FA), const Color(0xFFE4E9F0)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _buildSection(
              context,
              'Appearance',
              [
                _SettingsTile(
                  icon: Icons.palette_rounded,
                  title: 'Themes',
                  subtitle: 'Change the look and feel',
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const ThemeScreen(),
                      ),
                    );
                  },
                ),
                _SettingsTile(
                  icon: Icons.color_lens_rounded,
                  title: 'Accent Color',
                  subtitle: 'Customize accent color',
                  trailing: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: accentColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  onTap: () async {
                    final color = await showDialog<Color>(
                      context: context,
                      builder: (ctx) => _ColorPickerDialog(current: accentColor),
                    );
                    if (color != null) {
                      ref.read(settingsProvider.notifier).setAccentColor(color);
                    }
                  },
                ),
                _SettingsTile(
                  icon: Icons.grid_view_rounded,
                  title: 'Card Size',
                  subtitle: 'Adjust app card size',
                  trailing: SizedBox(
                    width: 120,
                    child: Slider(
                      value: cardSize,
                      min: 0.7,
                      max: 1.5,
                      onChanged: (v) {
                        ref.read(settingsProvider.notifier).setCardSize(v);
                      },
                    ),
                  ),
                ),
              ],
            ),
            _buildSection(
              context,
              'Applications (${apps.length})',
              [
                _SettingsTile(
                  icon: Icons.add_circle_outline_rounded,
                  title: 'Add Application',
                  subtitle: 'Add a new app to the launcher',
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const EditAppScreen(),
                      ),
                    );
                  },
                ),
                _SettingsTile(
                  icon: Icons.drive_file_rename_outline_rounded,
                  title: 'Edit Applications',
                  subtitle: 'Modify or remove existing apps',
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const EditAppScreen(editMode: true),
                      ),
                    );
                  },
                ),
                _SettingsTile(
                  icon: Icons.auto_fix_high_rounded,
                  title: 'Discover Apps',
                  subtitle: 'Scan for installed applications',
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    // TODO: Discover apps from start menu
                  },
                ),
              ],
            ),
            _buildSection(
              context,
              'Preferences',
              [
                _SettingsTile(
                  icon: Icons.touch_app_rounded,
                  title: 'Gesture Navigation',
                  subtitle: 'Enable swipe gestures',
                  trailing: Switch(
                    value: ref.watch(settingsProvider)['gestureNav'] as bool,
                    onChanged: (v) {
                      ref.read(settingsProvider.notifier).setGestureNav(v);
                    },
                  ),
                ),
                _SettingsTile(
                  icon: Icons.animation_rounded,
                  title: 'Animations',
                  subtitle: 'Enable interface animations',
                  trailing: Switch(
                    value: ref.watch(settingsProvider)['animationsEnabled'] as bool,
                    onChanged: (v) {
                      ref.read(settingsProvider.notifier).setAnimationsEnabled(v);
                    },
                  ),
                ),
                _SettingsTile(
                  icon: Icons.visibility_off_rounded,
                  title: 'Auto-hide',
                  subtitle: 'Auto-hide when not in use',
                  trailing: Switch(
                    value: ref.watch(settingsProvider)['autoHide'] as bool,
                    onChanged: (v) {
                      ref.read(settingsProvider.notifier).setAutoHide(v);
                    },
                  ),
                ),
                _SettingsTile(
                  icon: Icons.push_pin_rounded,
                  title: 'Always on Top',
                  subtitle: 'Keep launcher above other windows',
                  trailing: Switch(
                    value: ref.watch(settingsProvider)['alwaysOnTop'] as bool,
                    onChanged: (v) {
                      ref.read(settingsProvider.notifier).setAlwaysOnTop(v);
                    },
                  ),
                ),
                _SettingsTile(
                  icon: Icons.notifications_rounded,
                  title: 'Notification Center',
                  subtitle: 'Show notification center',
                  trailing: Switch(
                    value: ref.watch(settingsProvider)['notificationCenter'] as bool,
                    onChanged: (v) {
                      ref.read(settingsProvider.notifier).setNotificationCenter(v);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> tiles) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, top: 24, bottom: 12),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white38 : Colors.black45,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: isDark ? Colors.white.withAlpha(8) : Colors.white.withAlpha(180),
          ),
          child: Column(children: tiles),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(10),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: isDark ? Colors.white70 : Colors.black54),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: isDark ? Colors.white38 : Colors.black45,
        ),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }
}

class _ColorPickerDialog extends StatelessWidget {
  final Color current;

  const _ColorPickerDialog({required this.current});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Choose Accent Color'),
      content: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: AppConstants.accentColors.map((color) {
          final isSelected = color.toARGB32() == current.toARGB32();
          return GestureDetector(
            onTap: () => Navigator.of(context).pop(color),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
                border: isSelected
                    ? Border.all(color: Colors.white, width: 3)
                    : null,
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: color.withAlpha(80),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
