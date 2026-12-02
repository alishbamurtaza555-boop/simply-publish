import 'package:flutter/material.dart';
import 'package:simply_publish/models/social_platform.dart';
import 'package:simply_publish/screens/review/publish_decision_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class ReadyToPublishScreen extends StatelessWidget {
  const ReadyToPublishScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final platforms = AppState.publishPlatforms;
    return FlowScaffold(
      navTitle: 'Review',
      heading: 'Ready to publish?',
      subtitle: 'Review your destinations before submitting.',
      body: Column(
        children: [
          ...spaced([
            for (final p in platforms)
              AppCard(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    ThumbPlaceholder(
                      variant: AppState.versionThumb(p),
                      width: 78,
                      height: 78,
                      radius: 10,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              PlatformLogo(platform: p, size: 20),
                              const SizedBox(width: 6),
                              Text(p.label,
                                  style: AppText.caption.copyWith(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(AppState.versionTitle(p),
                              style: AppText.h2.copyWith(fontSize: 16)),
                          const SizedBox(height: 2),
                          Text(AppState.versionFormat(p),
                              style: AppText.caption),
                        ],
                      ),
                    ),
                    const SuccessLabel('Approved'),
                    const SizedBox(width: 6),
                  ],
                ),
              ),
          ]),
          const Gap(16),
          InfoBox('All ${platforms.length} content version${platforms.length == 1 ? '' : 's'} approved.',
              tone: InfoTone.success),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Choose publishing option',
        onPressed: () => go(context, const PublishDecisionScreen()),
      ),
    );
  }
}
