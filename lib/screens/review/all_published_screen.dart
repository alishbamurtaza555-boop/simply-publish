import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class AllPublishedScreen extends StatelessWidget {
  const AllPublishedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final platforms = AppState.publishPlatforms;
    final n = platforms.length;

    return FlowScaffold(
      navTitle: 'Publishing',
      heading: 'All posts published',
      subtitle: MockData.projectName,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 22),
            decoration: BoxDecoration(
              color: AppColors.successBg,
              borderRadius: BorderRadius.circular(AppRadius.tile),
            ),
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                      color: Color(0xFFD1FAE5), shape: BoxShape.circle),
                  child: const Icon(Icons.check_rounded,
                      color: AppColors.success, size: 30),
                ),
                const Gap(12),
                Text('$n of $n published',
                    style: AppText.h2.copyWith(
                        fontSize: 24, color: AppColors.successText)),
                const Gap(4),
                Text('Your content is live.',
                    style: AppText.subtitle
                        .copyWith(color: AppColors.successText)),
              ],
            ),
          ),
          const Gap(14),
          ...spaced([
            for (final p in platforms)
              ListRowCard(
                leading: PlatformLogo(platform: p, size: 40),
                title: p.label,
                subtitle: 'View published post',
                onTap: () =>
                    showSnack(context, 'Opening ${p.label} post (mock link)'),
                trailing: Text('Published',
                    style: AppText.link.copyWith(fontSize: 12)),
              ),
          ]),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Back to content',
        onPressed: () => backToShell(context, tab: 1),
      ),
    );
  }
}
