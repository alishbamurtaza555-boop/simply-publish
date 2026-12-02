import 'analytics.dart';
import 'connected_account.dart';
import 'content_models.dart';
import 'social_platform.dart';
import 'user_profile.dart';

export 'analytics.dart';
export 'connected_account.dart';
export 'content_models.dart';
export 'social_platform.dart';
export 'user_profile.dart';

/// All mock data used by the UI. No backend – everything lives in memory.
class MockData {
  MockData._();

  static const UserProfile user =
      UserProfile(name: 'Ahmed Khan', email: 'ahmed@example.com');

  static const String projectName = 'Smartphone Review';
  static const String videoFile = 'Smartphone_Review.mp4';
  static const String videoMeta = '1080p · 15 min 24 sec';
  static const String videoDuration = '15:24';
  static const String aiTitle = 'Is This Smartphone Really Worth Buying?';
  static const String aiDescription =
      'Camera quality, gaming performance and battery life tested in everyday use.';
  static const List<String> aiTags = [
    'Smartphone review',
    'Camera test',
    'Gaming',
  ];
  static const String timezone = 'Pakistan (PKT · UTC+5)';

  // ---- Accounts ----------------------------------------------------------
  static const List<ConnectedAccount> accounts = [
    ConnectedAccount(
        platform: SocialPlatform.youtube,
        displayName: 'Ahmed Tech',
        handle: 'Ahmed Tech'),
    ConnectedAccount(
        platform: SocialPlatform.instagram,
        displayName: 'Ahmed Tech',
        handle: '@ahmedtech'),
    ConnectedAccount(
        platform: SocialPlatform.facebook,
        displayName: 'Ahmed Tech Official',
        handle: 'Ahmed Tech Official'),
    ConnectedAccount(
        platform: SocialPlatform.tiktok,
        displayName: 'Ahmed Tech',
        handle: '@ahmedtech'),
  ];

  // ---- Analytics (per platform) -----------------------------------------
  static const Map<SocialPlatform, PlatformAnalytics> analytics = {
    SocialPlatform.youtube: PlatformAnalytics(
      platform: SocialPlatform.youtube,
      accountName: 'Ahmed Tech',
      kpis: [
        Kpi('Subscribers', '12.4K'),
        Kpi('Views', '84.2K'),
        Kpi('Watch time', '2.4K h'),
        Kpi('New subscribers', '+340'),
      ],
      trendTitle: 'Views trend',
      trend: [3.0, 3.6, 3.5, 4.6, 4.3, 5.1, 6.2],
    ),
    SocialPlatform.instagram: PlatformAnalytics(
      platform: SocialPlatform.instagram,
      accountName: 'Ahmed Tech',
      kpis: [
        Kpi('Followers', '8.6K'),
        Kpi('Reach', '42.5K'),
        Kpi('Engagement', '5.8%'),
        Kpi('New followers', '+210'),
      ],
      trendTitle: 'Reach trend',
      trend: [3.2, 3.8, 5.0, 4.3, 5.4, 5.9, 6.4],
    ),
    SocialPlatform.facebook: PlatformAnalytics(
      platform: SocialPlatform.facebook,
      accountName: 'Ahmed Tech Official',
      kpis: [
        Kpi('Followers', '5.2K'),
        Kpi('Reach', '18.4K'),
        Kpi('Video views', '24.6K'),
        Kpi('Reactions', '1.2K'),
      ],
      trendTitle: 'Views trend',
      trend: [3.0, 4.4, 3.8, 4.8, 5.8, 5.2, 6.0],
    ),
    SocialPlatform.tiktok: PlatformAnalytics(
      platform: SocialPlatform.tiktok,
      accountName: 'Ahmed Tech',
      kpis: [
        Kpi('Followers', '24.8K'),
        Kpi('Video views', '124K'),
        Kpi('Likes', '9.4K'),
        Kpi('Shares', '840'),
      ],
      trendTitle: 'Views trend',
      trend: [2.8, 3.6, 3.8, 4.6, 4.4, 6.0, 6.6],
    ),
  };

  // ---- AI processing -----------------------------------------------------
  static const List<AiStep> aiSteps = [
    AiStep('Video and speech analysis', AiStepStatus.complete),
    AiStep('Thumbnail concepts', AiStepStatus.generating),
    AiStep('Title, description and SEO', AiStepStatus.preparing),
    AiStep('Subtitles and chapters', AiStepStatus.queued),
  ];

  // ---- Clips -------------------------------------------------------------
  static const List<ClipSuggestion> clips = [
    ClipSuggestion(
        platform: SocialPlatform.instagram,
        title: 'Camera test',
        range: '05:40–06:15',
        seconds: 35,
        thumb: ThumbVariant.camera),
    ClipSuggestion(
        platform: SocialPlatform.tiktok,
        title: 'Gaming performance',
        range: '08:15–09:00',
        seconds: 45,
        thumb: ThumbVariant.gaming),
    ClipSuggestion(
        platform: SocialPlatform.facebook,
        title: 'Unboxing',
        range: '01:15–02:05',
        seconds: 50,
        thumb: ThumbVariant.unboxing),
  ];

  // ---- Platform versions (previews / publish) ---------------------------
  static const List<PlatformVersion> versions = [
    PlatformVersion(
      platform: SocialPlatform.youtube,
      title: 'Smartphone Review',
      format: 'Full video · 15:24',
      duration: '15:24',
      thumb: ThumbVariant.host,
      caption:
          'Camera, gaming and battery performance in a complete hands-on review.',
      hashtags: ['Smartphone', 'Camera test', 'Gaming'],
      scheduledAt: '03 Dec · 6:00 PM',
    ),
    PlatformVersion(
      platform: SocialPlatform.instagram,
      title: 'Camera Test',
      format: 'Reel · 35 sec',
      duration: '35 sec',
      thumb: ThumbVariant.camera,
      caption:
          'This smartphone camera surprised me! See the daylight and low-light results.',
      hashtags: ['#TechReview', '#CameraTest', '#Smartphone'],
      scheduledAt: '04 Dec · 8:00 PM',
    ),
    PlatformVersion(
      platform: SocialPlatform.facebook,
      title: 'Unboxing',
      format: 'Reel · 50 sec',
      duration: '50 sec',
      thumb: ThumbVariant.unboxing,
      caption:
          'A first look at the design, accessories and what comes in the box.',
      hashtags: ['#Unboxing', '#TechReview', '#Smartphone'],
      scheduledAt: '05 Dec · 5:00 PM',
    ),
    PlatformVersion(
      platform: SocialPlatform.tiktok,
      title: 'Gaming Test',
      format: 'Video · 45 sec',
      duration: '45 sec',
      thumb: ThumbVariant.gaming,
      caption:
          'Can this phone handle intense gaming? Watch the real performance test.',
      hashtags: ['#TechTok', '#GamingTest', '#MobileGaming'],
      scheduledAt: '06 Dec · 7:00 PM',
    ),
  ];

  // ---- Publishing queue (2 of 4 published, TikTok failed) ---------------
  static const List<PlatformVersion> publishQueue = [
    PlatformVersion(
        platform: SocialPlatform.youtube,
        title: 'Smartphone Review',
        format: 'YouTube',
        duration: '15:24',
        thumb: ThumbVariant.host,
        status: PublishStatus.published),
    PlatformVersion(
        platform: SocialPlatform.instagram,
        title: 'Camera Test',
        format: 'Instagram',
        duration: '35 sec',
        thumb: ThumbVariant.camera,
        status: PublishStatus.published),
    PlatformVersion(
        platform: SocialPlatform.facebook,
        title: 'Unboxing',
        format: 'Facebook',
        duration: '50 sec',
        thumb: ThumbVariant.unboxing,
        status: PublishStatus.uploading),
    PlatformVersion(
        platform: SocialPlatform.tiktok,
        title: 'Gaming Test',
        format: 'TikTok',
        duration: '45 sec',
        thumb: ThumbVariant.gaming,
        status: PublishStatus.needsAttention),
  ];

  // ---- Library -----------------------------------------------------------
  static const ContentProject mainProject = ContentProject(
    title: 'Smartphone Review',
    subtitle: '4 platform versions · Published',
    thumb: ThumbVariant.host,
    status: PublishStatus.published,
    versions: [
      PlatformVersion(
          platform: SocialPlatform.youtube,
          title: 'Full review',
          format: 'YouTube',
          duration: '15:24',
          thumb: ThumbVariant.host,
          status: PublishStatus.published),
      PlatformVersion(
          platform: SocialPlatform.instagram,
          title: 'Camera Test',
          format: 'Instagram',
          duration: '35 sec',
          thumb: ThumbVariant.camera,
          status: PublishStatus.published),
      PlatformVersion(
          platform: SocialPlatform.facebook,
          title: 'Unboxing',
          format: 'Facebook',
          duration: '50 sec',
          thumb: ThumbVariant.unboxing,
          status: PublishStatus.published),
      PlatformVersion(
          platform: SocialPlatform.tiktok,
          title: 'Gaming Test',
          format: 'TikTok',
          duration: '45 sec',
          thumb: ThumbVariant.gaming,
          status: PublishStatus.published),
    ],
  );

  static const List<ContentProject> otherProjects = [
    ContentProject(
        title: 'Desk setup tour',
        subtitle: 'Instagram · Scheduled 7 Dec',
        thumb: ThumbVariant.desk,
        status: PublishStatus.scheduled),
    ContentProject(
        title: 'Gaming stress test',
        subtitle: 'YouTube · Draft',
        thumb: ThumbVariant.gaming,
        status: PublishStatus.draft),
  ];

  // ---- Planner (week 03–09 Dec 2026) -------------------------------------
  static const List<String> weekDays = [
    'Thu', 'Fri', 'Sat', 'Sun', 'Mon', 'Tue', 'Wed'
  ];
  static const List<int> weekDates = [3, 4, 5, 6, 7, 8, 9];

  static const List<ScheduledPost> scheduledPosts = [
    ScheduledPost(
        platform: SocialPlatform.youtube,
        title: 'Smartphone Review',
        when: '03 Dec · 6 PM',
        day: 3),
    ScheduledPost(
        platform: SocialPlatform.instagram,
        title: 'Camera Test',
        when: '04 Dec · 8 PM',
        day: 4),
    ScheduledPost(
        platform: SocialPlatform.facebook,
        title: 'Unboxing',
        when: '05 Dec · 5 PM',
        day: 5),
    ScheduledPost(
        platform: SocialPlatform.tiktok,
        title: 'Gaming Test',
        when: '06 Dec · 7 PM',
        day: 6),
  ];

  // ---- Notifications -----------------------------------------------------
  static const List<AppNotification> notifications = [
    AppNotification(
        kind: NotificationKind.ai,
        title: 'All content is ready',
        subtitle: 'Smartphone Review · AI preparation',
        today: true),
    AppNotification(
        kind: NotificationKind.published,
        title: 'Post published',
        subtitle: 'YouTube · Smartphone Review',
        today: true),
    AppNotification(
        kind: NotificationKind.reconnect,
        title: 'Reconnect needed',
        subtitle: 'TikTok authorization expired',
        today: true),
    AppNotification(
        kind: NotificationKind.schedule,
        title: 'Schedule confirmed',
        subtitle: '4 posts · December 3–6',
        today: false),
    AppNotification(
        kind: NotificationKind.connected,
        title: 'Account connected',
        subtitle: 'Instagram · @ahmedtech',
        today: false),
  ];
}
