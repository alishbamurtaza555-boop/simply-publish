import 'social_platform.dart';

enum PublishStatus { draft, scheduled, uploading, published, needsAttention }

extension PublishStatusX on PublishStatus {
  String get label {
    switch (this) {
      case PublishStatus.draft:
        return 'Draft';
      case PublishStatus.scheduled:
        return 'Scheduled';
      case PublishStatus.uploading:
        return 'Uploading';
      case PublishStatus.published:
        return 'Published';
      case PublishStatus.needsAttention:
        return 'Needs attention';
    }
  }
}

/// Visual variants for the placeholder thumbnails (no photo assets required).
enum ThumbVariant { host, camera, unboxing, gaming, desk }

/// One platform-specific version of a project (YouTube full video, IG reel...).
class PlatformVersion {
  final SocialPlatform platform;
  final String title; // "Smartphone Review", "Camera Test"...
  final String format; // "Full video · 15:24"
  final String duration; // "15:24" / "35 sec"
  final ThumbVariant thumb;
  final PublishStatus status;
  final String caption;
  final List<String> hashtags;
  final String scheduledAt; // "03 Dec · 6:00 PM"
  final bool approved;

  const PlatformVersion({
    required this.platform,
    required this.title,
    required this.format,
    required this.duration,
    required this.thumb,
    this.status = PublishStatus.draft,
    this.caption = '',
    this.hashtags = const [],
    this.scheduledAt = '',
    this.approved = false,
  });

  PlatformVersion copyWith({
    PublishStatus? status,
    String? caption,
    List<String>? hashtags,
    String? scheduledAt,
    bool? approved,
  }) =>
      PlatformVersion(
        platform: platform,
        title: title,
        format: format,
        duration: duration,
        thumb: thumb,
        status: status ?? this.status,
        caption: caption ?? this.caption,
        hashtags: hashtags ?? this.hashtags,
        scheduledAt: scheduledAt ?? this.scheduledAt,
        approved: approved ?? this.approved,
      );
}

/// A content project (e.g. "Smartphone Review") shown in the library.
class ContentProject {
  final String title;
  final String subtitle; // "4 platform versions · Published"
  final ThumbVariant thumb;
  final PublishStatus status;
  final List<PlatformVersion> versions;

  const ContentProject({
    required this.title,
    required this.subtitle,
    required this.thumb,
    required this.status,
    this.versions = const [],
  });
}

class ClipSuggestion {
  final SocialPlatform platform;
  final String title;
  final String range; // "05:40–06:15"
  final int seconds;
  final ThumbVariant thumb;
  final bool selected;

  const ClipSuggestion({
    required this.platform,
    required this.title,
    required this.range,
    required this.seconds,
    required this.thumb,
    this.selected = true,
  });

  ClipSuggestion copyWith({bool? selected}) => ClipSuggestion(
        platform: platform,
        title: title,
        range: range,
        seconds: seconds,
        thumb: thumb,
        selected: selected ?? this.selected,
      );
}

enum AiStepStatus { complete, generating, preparing, queued }

extension AiStepStatusX on AiStepStatus {
  String get label {
    switch (this) {
      case AiStepStatus.complete:
        return 'Complete';
      case AiStepStatus.generating:
        return 'Generating';
      case AiStepStatus.preparing:
        return 'Preparing';
      case AiStepStatus.queued:
        return 'Queued';
    }
  }
}

class AiStep {
  final String title;
  final AiStepStatus status;

  const AiStep(this.title, this.status);
}

class ScheduledPost {
  final SocialPlatform platform;
  final String title;
  final String when; // "03 Dec · 6 PM"
  final int day; // day-of-month used by the planner strip

  const ScheduledPost({
    required this.platform,
    required this.title,
    required this.when,
    required this.day,
  });
}

enum NotificationKind { ai, published, reconnect, schedule, connected }

class AppNotification {
  final NotificationKind kind;
  final String title;
  final String subtitle;
  final bool today;

  const AppNotification({
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.today,
  });
}
