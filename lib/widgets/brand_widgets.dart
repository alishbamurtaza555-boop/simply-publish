import 'package:flutter/material.dart';

import '../models/social_platform.dart';
import '../theme/app_theme.dart';
import 'glass.dart';

/// Purple rounded square with the paper-plane mark.
class BrandMark extends StatelessWidget {
  final double size;

  const BrandMark({super.key, this.size = 36});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: raisedPurple(size * 0.28),
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: size * 0.04,
            right: size * 0.04,
            top: size * 0.03,
            height: size * 0.42,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size * 0.25),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.32),
                    Colors.white.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          Transform.rotate(
            angle: -0.55,
            child: Icon(Icons.send_rounded,
                color: Colors.white,
                size: size * 0.5,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    offset: const Offset(0, 2),
                    blurRadius: 4,
                  ),
                ]),
          ),
        ],
      ),
    );
  }
}

/// Logo + "Simply Publish" wordmark used in headers.
class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const BrandMark(size: 34),
        const SizedBox(width: 10),
        Text('Simply Publish',
            style: AppText.h2.copyWith(fontSize: 18)),
      ],
    );
  }
}

/// Rounded-square platform logo drawn with Material primitives
/// (no asset files needed).
class PlatformLogo extends StatelessWidget {
  final SocialPlatform platform;
  final double size;

  const PlatformLogo({super.key, required this.platform, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(size * 0.26);
    Widget glyph;
    BoxDecoration deco;

    switch (platform) {
      case SocialPlatform.youtube:
        deco = BoxDecoration(color: platform.brandColor, borderRadius: radius);
        glyph = Container(
          width: size * 0.62,
          height: size * 0.44,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(size * 0.12),
          ),
          child: Icon(Icons.play_arrow_rounded,
              color: platform.brandColor, size: size * 0.4),
        );
        break;
      case SocialPlatform.instagram:
        deco = BoxDecoration(
          borderRadius: radius,
          gradient: const LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [Color(0xFFF58529), Color(0xFFDD2A7B), Color(0xFF8134AF)],
          ),
        );
        glyph = Icon(Icons.photo_camera_outlined,
            color: Colors.white, size: size * 0.58);
        break;
      case SocialPlatform.facebook:
        deco = BoxDecoration(color: platform.brandColor, borderRadius: radius);
        glyph = Text('f',
            style: TextStyle(
              color: Colors.white,
              fontSize: size * 0.7,
              fontWeight: FontWeight.w900,
              height: 1,
            ));
        break;
      case SocialPlatform.tiktok:
        deco = BoxDecoration(color: platform.brandColor, borderRadius: radius);
        glyph = Icon(Icons.music_note_rounded,
            color: Colors.white, size: size * 0.6);
        break;
    }

    return Container(
      width: size,
      height: size,
      decoration: deco.copyWith(
        border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: platform.brandColor.withValues(alpha: 0.38),
            blurRadius: size * 0.35,
            offset: Offset(0, size * 0.12),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: glyph,
    );
  }
}

/// Lavender rounded square holding a purple icon (list tile leading icon).
class IconBadge extends StatelessWidget {
  final IconData icon;
  final double size;

  const IconBadge({super.key, required this.icon, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.glass(1), AppColors.lavenderDeep],
        ),
        border: Border.all(color: AppColors.rim(0.9)),
        borderRadius: BorderRadius.circular(size * 0.3),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.18),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, color: AppColors.primary, size: size * 0.52),
    );
  }
}

/// Small circular profile avatar (initials – no photo asset needed).
class UserAvatar extends StatelessWidget {
  final String initials;
  final double size;

  const UserAvatar({super.key, this.initials = 'AK', this.size = 34});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8BADC5), Color(0xFF476C8A)],
        ),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(initials,
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: size * 0.38)),
    );
  }
}
