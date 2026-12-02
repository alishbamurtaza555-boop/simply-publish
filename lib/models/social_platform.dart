import 'package:flutter/material.dart';

enum SocialPlatform { youtube, instagram, facebook, tiktok }

extension SocialPlatformX on SocialPlatform {
  String get label {
    switch (this) {
      case SocialPlatform.youtube:
        return 'YouTube';
      case SocialPlatform.instagram:
        return 'Instagram';
      case SocialPlatform.facebook:
        return 'Facebook';
      case SocialPlatform.tiktok:
        return 'TikTok';
    }
  }

  Color get brandColor {
    switch (this) {
      case SocialPlatform.youtube:
        return const Color(0xFFFF0033);
      case SocialPlatform.instagram:
        return const Color(0xFFC13584);
      case SocialPlatform.facebook:
        return const Color(0xFF1877F2);
      case SocialPlatform.tiktok:
        return const Color(0xFF111827);
    }
  }

  /// Native content format used when publishing to this platform.
  String get formatLabel {
    switch (this) {
      case SocialPlatform.youtube:
        return 'Full video';
      case SocialPlatform.instagram:
        return 'Reel';
      case SocialPlatform.facebook:
        return 'Reel';
      case SocialPlatform.tiktok:
        return 'Video';
    }
  }
}
