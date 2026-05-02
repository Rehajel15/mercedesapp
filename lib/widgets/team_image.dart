import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'section_header.dart';

/// Loads a local asset and falls back to a brand-aligned gradient
/// placeholder with Mercedes star on error.
class TeamImage extends StatelessWidget {
  const TeamImage({
    super.key,
    required this.asset,
    this.fit = BoxFit.cover,
    this.placeholderColor,
    this.placeholderLabel,
    this.borderRadius,
    this.height,
    this.width,
  });

  final String asset;
  final BoxFit fit;
  final Color? placeholderColor;
  final String? placeholderLabel;
  final BorderRadius? borderRadius;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      asset,
      fit: fit,
      height: height,
      width: width,
      errorBuilder: (_, _, _) => _Placeholder(
        color: placeholderColor ?? AppColors.petronas,
        label: placeholderLabel,
        height: height,
        width: width,
      ),
    );
    if (borderRadius == null) return image;
    return ClipRRect(borderRadius: borderRadius!, child: image);
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({
    required this.color,
    this.label,
    this.height,
    this.width,
  });

  final Color color;
  final String? label;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: 0.65),
            AppColors.charcoal,
            AppColors.black,
          ],
          stops: const [0.0, 0.6, 1.0],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: StarLogo(size: 180, color: Colors.white.withValues(alpha: 0.06)),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                StarLogo(size: 36, color: Colors.white.withValues(alpha: 0.85)),
                if (label != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    label!.toUpperCase(),
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
