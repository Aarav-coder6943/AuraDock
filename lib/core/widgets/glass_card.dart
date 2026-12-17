import 'dart:ui';
import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../constants/theme_constants.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double? height;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final List<BoxShadow>? boxShadow;
  final Gradient? gradient;
  final Color? backgroundColor;
  final double blurSigma;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool animateOnHover;

  const GlassCard({
    super.key,
    required this.child,
    this.borderRadius = AppConstants.cardBorderRadius,
    this.height,
    this.width,
    this.padding,
    this.margin,
    this.boxShadow,
    this.gradient,
    this.backgroundColor,
    this.blurSigma = ThemeConstants.glassBlurSigma,
    this.onTap,
    this.onLongPress,
    this.animateOnHover = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = backgroundColor ??
        (isDark ? ThemeConstants.glassDark : ThemeConstants.glassLight);

    return Container(
      height: height,
      width: width,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: boxShadow ??
            [
              BoxShadow(
                color: isDark
                    ? ThemeConstants.shadowDark
                    : ThemeConstants.shadowLight,
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blurSigma,
            sigmaY: blurSigma,
          ),
          child: Container(
            height: height,
            width: width,
            padding: padding ?? AppConstants.cardPadding,
            decoration: BoxDecoration(
              gradient: gradient,
              color: bgColor,
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: Colors.white.withAlpha(25),
                width: 0.5,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
