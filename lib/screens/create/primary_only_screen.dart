import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/review/preview_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

/// "YouTube only" – no clips, go straight to review.
class PrimaryOnlyScreen extends StatelessWidget {
  const PrimaryOnlyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = AppState.primary;
    final others = SocialPlatform.values
        .where((x) => x != p)
        .map((x) => x.label)
        .toList();
    final othersText =
        '${others.sublist(0, others.length - 1).join(', ')} or ${others.last}';

    return FlowScaffold(
      navTitle: 'Review',
      heading: '${p.label} only',
      subtitle: 'You chose not to create additional clips.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ThumbPlaceholder(
            variant: ThumbVariant.host,
            aspectRatio: 16 / 9.4,
            overlayTitle: 'WORTH IT?',
            overlaySubtitle: 'SMARTPHONE REVIEW',
          ),
          const Gap(12),
          Text(AppState.title, style: AppText.h2.copyWith(fontSize: 17)),
          const Gap(12),
          Row(
            children: [
              PlatformLogo(platform: p, size: 38),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${AppState.account(p).displayName} · ${p.formatLabel}',
                      style: AppText.title),
                  const SizedBox(height: 2),
                  Text('${MockData.videoDuration} · Ready for review',
                      style: AppText.caption),
                ],
              ),
            ],
          ),
          const Gap(14),
          InfoBox('No $othersText clips will be generated.',
              tone: InfoTone.success),
          const Gap(18),
          Text('Included', style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(8),
          Text('Thumbnail, title, description, tags, subtitles',
              style: AppText.body),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Review & publish',
        onPressed: () => go(context, const PreviewScreen()),
      ),
    );
  }
}
