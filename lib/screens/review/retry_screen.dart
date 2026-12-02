import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/auth/oauth_handoff_screen.dart';
import 'package:simply_publish/screens/review/all_published_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

/// TikTok retry flow: reconnect, then retry only the failed item.
class RetryScreen extends StatefulWidget {
  const RetryScreen({super.key});

  @override
  State<RetryScreen> createState() => _RetryScreenState();
}

class _RetryScreenState extends State<RetryScreen> {
  static const SocialPlatform _failed = SocialPlatform.tiktok;
  bool _reconnected = false;
  bool _retrying = false;

  Future<void> _reconnect() async {
    AppState.connected.remove(_failed); // force a fresh authorization
    await go<void>(context, const OAuthHandoffScreen(platform: _failed));
    if (!mounted) return;
    setState(() => _reconnected = AppState.connected.contains(_failed));
  }

  Future<void> _retry() async {
    setState(() => _retrying = true);
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    goReplace(context, const AllPublishedScreen());
  }

  @override
  Widget build(BuildContext context) {
    final done = MockData.publishQueue
        .where((v) =>
            v.status == PublishStatus.published &&
            AppState.publishPlatforms.contains(v.platform))
        .toList();

    return FlowScaffold(
      navTitle: 'Publishing',
      heading: 'Reconnect & retry',
      subtitle: 'Only the failed TikTok item will be retried.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(8),
          const Center(child: PlatformLogo(platform: _failed, size: 68)),
          const Gap(14),
          Center(
              child: Text('Gaming Test',
                  style: AppText.h2.copyWith(fontSize: 21))),
          const Gap(4),
          Center(
              child: Text('@ahmedtech · 45 sec', style: AppText.subtitle)),
          const Gap(18),
          if (_reconnected)
            const InfoBox('TikTok reconnected. You can retry publishing now.',
                tone: InfoTone.success)
          else
            const InfoBox(
                'Your TikTok authorization has expired. Reconnect before retrying.',
                tone: InfoTone.warning),
          const Gap(22),
          Text('Already published', style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(12),
          ...spaced([
            for (final v in done)
              ListRowCard(
                leading: const IconBadge(icon: Icons.check_rounded),
                title: v.platform.label,
                subtitle: v.title,
                trailing: Text('Done',
                    style: AppText.caption
                        .copyWith(fontWeight: FontWeight.w700)),
              ),
          ]),
        ],
      ),
      bottom: _retrying
          ? SizedBox(
              height: 52,
              child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary)),
            )
          : PrimaryButton(
              label: _reconnected ? 'Retry publishing' : 'Reconnect TikTok',
              onPressed: _reconnected ? _retry : _reconnect,
            ),
    );
  }
}
