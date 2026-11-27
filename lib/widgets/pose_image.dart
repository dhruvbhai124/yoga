import 'package:flutter/material.dart';

import '../models/yoga_pose.dart';
import '../theme/app_theme.dart';

/// Displays the bundled illustration image for a [YogaPose] inside a softly
/// framed container with Hero transition support and a clean fallback.
class PoseImage extends StatelessWidget {
  const PoseImage({
    super.key,
    required this.pose,
    this.borderRadius = 16,
    this.fit = BoxFit.cover,
    this.useHero = true,
  });

  final YogaPose pose;
  final double borderRadius;
  final BoxFit fit;
  final bool useHero;

  @override
  Widget build(BuildContext context) {
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        color: AppTheme.imageBackdrop,
        child: Image.asset(
          pose.imageAsset,
          fit: fit,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppTheme.imageBackdrop,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    pose.category.icon,
                    size: 40,
                    color: AppTheme.primarySage.withValues(alpha: 0.7),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    pose.sanskritName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppTheme.primarySage,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );

    if (!useHero) return image;
    return Hero(
      tag: 'pose-image-${pose.id}',
      child: image,
    );
  }
}
