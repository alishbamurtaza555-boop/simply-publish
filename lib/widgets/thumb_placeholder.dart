import 'package:flutter/material.dart';

import '../models/content_models.dart';
import '../theme/app_theme.dart';

/// Stand-in for video thumbnails/photos: purple gradient + icon, with the
/// optional dark title overlay ("WORTH IT?") and duration badge from the
/// mockups. Swap for Image.asset later without touching screens.
class ThumbPlaceholder extends StatelessWidget {
  final ThumbVariant variant;
  final double? width;
  final double? height;
  final double aspectRatio;
  final String? duration;
  final String? overlayTitle;
  final String? overlaySubtitle;
  final String? bottomLabel; // dark pill centered at the bottom
  final String? badge; // purple "Selected" tag top-left
  final double radius;

  const ThumbPlaceholder({
    super.key,
    this.variant = ThumbVariant.host,
    this.width,
    this.height,
    this.aspectRatio = 16 / 9,
    this.duration,
    this.overlayTitle,
    this.overlaySubtitle,
    this.bottomLabel,
    this.badge,
    this.radius = 14,
  });

  List<Color> get _colors {
    switch (variant) {
      case ThumbVariant.host:
        return const [Color(0xFFC4B5FD), Color(0xFF6D28D9)];
      case ThumbVariant.camera:
        return const [Color(0xFFDDD6FE), Color(0xFF8B5CF6)];
      case ThumbVariant.unboxing:
        return const [Color(0xFFE9D5FF), Color(0xFFA78BFA)];
      case ThumbVariant.gaming:
        return const [Color(0xFFA78BFA), Color(0xFF4C1D95)];
      case ThumbVariant.desk:
        return const [Color(0xFFEDE9FE), Color(0xFF9F7AEA)];
    }
  }

  IconData get _icon {
    switch (variant) {
      case ThumbVariant.host:
        return Icons.person_rounded;
      case ThumbVariant.camera:
        return Icons.camera_rounded;
      case ThumbVariant.unboxing:
        return Icons.inventory_2_rounded;
      case ThumbVariant.gaming:
        return Icons.sports_esports_rounded;
      case ThumbVariant.desk:
        return Icons.desktop_windows_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final body = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _colors,
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Icon(_icon,
                size: 56, color: Colors.white.withValues(alpha: 0.55)),
          ),
          if (overlayTitle != null)
            Positioned(
              left: 10,
              bottom: 10,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.ink,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(overlayTitle!,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w900)),
                    if (overlaySubtitle != null)
                      Text(overlaySubtitle!,
                          style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 8.5,
                              fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
          if (bottomLabel != null)
            Positioned(
              left: 8,
              right: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 6),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.ink,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(bottomLabel!,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700)),
              ),
            ),
          if (duration != null)
            Positioned(
              right: 8,
              top: bottomLabel != null ? 8 : null,
              bottom: bottomLabel != null ? null : 8,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.ink,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(duration!,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700)),
              ),
            ),
          if (badge != null)
            Positioned(
              left: 8,
              top: 8,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(badge!,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700)),
              ),
            ),
        ],
      ),
    );

    final framed = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4C1D95).withValues(alpha: 0.22),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: Colors.white.withValues(alpha: 0.55)),
        ),
        child: body,
      ),
    );

    if (width != null || height != null) {
      return SizedBox(width: width, height: height, child: framed);
    }
    return AspectRatio(aspectRatio: aspectRatio, child: framed);
  }
}
