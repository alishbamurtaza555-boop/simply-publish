import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/widgets/widgets.dart';

/// Mock "official authorization" handoff for one platform.
class OAuthHandoffScreen extends StatefulWidget {
  final SocialPlatform platform;

  const OAuthHandoffScreen({super.key, required this.platform});

  @override
  State<OAuthHandoffScreen> createState() => _OAuthHandoffScreenState();
}

class _OAuthHandoffScreenState extends State<OAuthHandoffScreen> {
  bool _loading = false;

  String get _provider {
    switch (widget.platform) {
      case SocialPlatform.youtube:
        return 'Google';
      case SocialPlatform.instagram:
      case SocialPlatform.facebook:
        return 'Meta';
      case SocialPlatform.tiktok:
        return 'TikTok';
    }
  }

  List<(IconData, String, String)> get _access {
    final p = widget.platform;
    final noun = p == SocialPlatform.youtube
        ? 'channel'
        : p == SocialPlatform.facebook
            ? 'page'
            : 'account';
    return [
      (Icons.link_rounded, '${noun[0].toUpperCase()}${noun.substring(1)} information',
          'Identify your selected $noun'),
      (Icons.videocam_outlined, 'Upload videos', 'Publish approved content'),
      (Icons.bar_chart_rounded, 'Analytics', 'Read available $noun metrics'),
    ];
  }

  Future<void> _authorize() async {
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    if (!mounted) return;
    AppState.connect(widget.platform);
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
          SnackBar(content: Text('${widget.platform.label} connected')));
  }

  @override
  Widget build(BuildContext context) {
    final account = AppState.account(widget.platform);
    return FlowScaffold(
      navTitle: 'Connect account',
      heading: 'Connect ${widget.platform.label}',
      subtitle: 'Secure authorization handoff',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(8),
          Center(child: PlatformLogo(platform: widget.platform, size: 76)),
          const Gap(16),
          Center(
              child: Text(account.displayName,
                  style: AppText.h2.copyWith(fontSize: 20))),
          const Gap(6),
          Center(
            child: Text('Select account and grant access on $_provider.',
                style: AppText.subtitle),
          ),
          const Gap(28),
          Text('Requested access', style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(12),
          ...spaced([
            for (final a in _access)
              ListRowCard(
                leading: IconBadge(icon: a.$1),
                title: a.$2,
                subtitle: a.$3,
              ),
          ]),
          const Gap(14),
          const InfoBox('Permissions are managed by the platform.'),
        ],
      ),
      bottom: _loading
          ? SizedBox(
              height: 52,
              child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary)),
            )
          : PrimaryButton(
              label: 'Continue to $_provider', onPressed: _authorize),
    );
  }
}
