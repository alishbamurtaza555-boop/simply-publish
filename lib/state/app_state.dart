import 'package:flutter/foundation.dart';

import '../models/mock_data.dart';

/// Tiny in-memory app state (no packages – screens use setState and read
/// these static values; ValueNotifiers are used only where another tab must
/// react, e.g. Home after connecting accounts).
class AppState {
  AppState._();

  // ---- Navigation / session ---------------------------------------------
  static final ValueNotifier<int> tab = ValueNotifier<int>(0);
  static final ValueNotifier<int> rev = ValueNotifier<int>(0);
  static final Set<SocialPlatform> connected = <SocialPlatform>{};

  static bool get hasAccounts => connected.isNotEmpty;

  static void connect(SocialPlatform p) {
    connected.add(p);
    rev.value++;
  }

  static void connectAll() {
    connected.addAll(SocialPlatform.values);
    rev.value++;
  }

  static void signOut() {
    connected.clear();
    tab.value = 0;
    rev.value++;
    resetFlow();
  }

  // ---- Create flow -------------------------------------------------------
  static SocialPlatform primary = SocialPlatform.youtube;
  static bool createClips = true;
  static Set<SocialPlatform> clipPlatforms = {
    SocialPlatform.instagram,
    SocialPlatform.tiktok,
    SocialPlatform.facebook,
  };
  static String aiInstructions =
      'Use English captions and an attractive, clean thumbnail.';
  static String title = MockData.aiTitle;
  static String description = MockData.aiDescription;
  static List<String> tags = List<String>.of(MockData.aiTags);

  static void resetFlow() {
    primary = SocialPlatform.youtube;
    createClips = true;
    clipPlatforms = {
      SocialPlatform.instagram,
      SocialPlatform.tiktok,
      SocialPlatform.facebook,
    };
    title = MockData.aiTitle;
    description = MockData.aiDescription;
    tags = List<String>.of(MockData.aiTags);
  }

  /// Platforms that will receive a version: primary first, then clip targets.
  static List<SocialPlatform> get publishPlatforms => [
        primary,
        if (createClips)
          ...SocialPlatform.values
              .where((p) => p != primary && clipPlatforms.contains(p)),
      ];

  static ConnectedAccount account(SocialPlatform p) =>
      MockData.accounts.firstWhere((a) => a.platform == p);

  static PlatformVersion version(SocialPlatform p) =>
      MockData.versions.firstWhere((v) => v.platform == p);

  static String versionTitle(SocialPlatform p) =>
      p == primary ? MockData.projectName : version(p).title;

  static String versionFormat(SocialPlatform p) => p == primary
      ? '${p.formatLabel} · ${MockData.videoDuration}'
      : version(p).format;

  static ThumbVariant versionThumb(SocialPlatform p) =>
      p == primary ? ThumbVariant.host : version(p).thumb;
}
