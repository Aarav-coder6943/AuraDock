import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/theme_model.dart';
import '../../data/providers/theme_provider.dart';

class ThemeScreen extends ConsumerWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTheme = ref.watch(themeProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Themes'),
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
            colors: currentTheme.brightness == Brightness.dark
                ? [const Color(0xFF0D0D1A), const Color(0xFF1A1A2E)]
                : [const Color(0xFFF5F7FA), const Color(0xFFE4E9F0)],
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(24),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.4,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: ThemeModel.themes.length,
          itemBuilder: (context, index) {
            final theme = ThemeModel.themes[index];
            final isSelected = currentTheme.type == theme.type;

            return GestureDetector(
              onTap: () {
                ref.read(themeProvider.notifier).setTheme(theme.type);
              },
              child: AnimatedContainer(
                duration: AppConstants.animationFast,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: isSelected
                      ? Border.all(color: theme.primaryColor, width: 2)
                      : Border.all(color: Colors.white.withAlpha(10)),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: theme.primaryColor.withAlpha(40),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.brightness == Brightness.dark
                          ? (theme.backgroundColor ?? const Color(0xFF1A1A2E))
                          : Colors.white,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: theme.primaryColor.withAlpha(25),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            _themeIcon(theme.type),
                            color: theme.primaryColor,
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          theme.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: theme.brightness == Brightness.dark
                                ? Colors.white
                                : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: theme.primaryColor.withAlpha(20),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            isSelected ? 'Active' : 'Tap to apply',
                            style: TextStyle(
                              fontSize: 11,
                              color: theme.primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  IconData _themeIcon(ThemeType type) {
    switch (type) {
      case ThemeType.dark:
        return Icons.dark_mode_rounded;
      case ThemeType.light:
        return Icons.light_mode_rounded;
      case ThemeType.amoled:
        return Icons.phone_android_rounded;
      case ThemeType.transparent:
        return Icons.opacity_rounded;
      case ThemeType.cyber:
        return Icons.bolt_rounded;
      case ThemeType.nothing:
        return Icons.radio_button_checked_rounded;
      case ThemeType.glass:
        return Icons.water_drop_rounded;
      case ThemeType.material3:
        return Icons.palette_rounded;
    }
  }
}
