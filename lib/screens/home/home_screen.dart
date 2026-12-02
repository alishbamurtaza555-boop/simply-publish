import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/auth/connect_accounts_screen.dart';
import 'package:simply_publish/screens/create/upload_screen.dart';
import 'package:simply_publish/screens/profile/notifications_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  SocialPlatform _selected = SocialPlatform.youtube;
  bool _picked = false;

  void _startUpload() {
    AppState.resetFlow();
    go(context, const UploadScreen());
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: AppState.rev,
      builder: (context, _, __) {
        if (!AppState.hasAccounts) return _empty(context);
        if (!_picked && !AppState.connected.contains(_selected)) {
          _selected = SocialPlatform.values
              .firstWhere((p) => AppState.connected.contains(p));
        }
        return _dashboard(context);
      },
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.screen, 12, AppSpacing.screen, 0),
      child: Row(
        children: [
          const BrandHeader(),
          const Spacer(),
          ValueListenableBuilder<bool>(
            valueListenable: AppTheme.dark,
            builder: (_, d, __) => IconButton(
              tooltip: d ? 'Light mode' : 'Dark mode',
              onPressed: AppTheme.toggle,
              icon: Icon(
                d ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          IconButton(
            onPressed: () => go(context, const NotificationsScreen()),
            icon: Icon(Icons.notifications_none_rounded,
                color: AppColors.textPrimary),
          ),
          GestureDetector(
            onTap: () => AppState.tab.value = 4,
            child: const UserAvatar(size: 34),
          ),
        ],
      ),
    );
  }

  // ---- Empty state --------------------------------------------------------
  Widget _empty(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screen),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(16),
                  Text('Welcome, ${MockData.user.firstName}',
                      style: AppText.h1),
                  const Gap(6),
                  Text('Connect an account to see its analytics.',
                      style: AppText.subtitle),
                  const Gap(22),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 28),
                    decoration: BoxDecoration(
                      color: AppColors.lavender,
                      borderRadius: BorderRadius.circular(AppRadius.tile),
                    ),
                    child: Column(
                      children: [
                        const BrandMark(size: 88),
                        const Gap(16),
                        Text('Your analytics start here',
                            style: AppText.h2.copyWith(fontSize: 20)),
                        const Gap(6),
                        Text('No accounts connected yet.',
                            style: AppText.subtitle),
                      ],
                    ),
                  ),
                  const Gap(16),
                  PrimaryButton(
                    label: 'Connect accounts',
                    onPressed: () =>
                        go(context, const ConnectAccountsScreen()),
                  ),
                  const Gap(26),
                  Text('Create without connecting',
                      style: AppText.h2.copyWith(fontSize: 16)),
                  const Gap(12),
                  ListRowCard(
                    leading: const IconBadge(icon: Icons.videocam_outlined),
                    title: 'Upload a video',
                    subtitle: 'Prepare content and save a draft',
                    onTap: _startUpload,
                    trailing: Icon(Icons.chevron_right_rounded,
                        color: AppColors.textSecondary),
                  ),
                  const Gap(16),
                  const InfoBox('Publishing requires an authorized account.'),
                  const Gap(16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---- Analytics ----------------------------------------------------------
  Widget _dashboard(BuildContext context) {
    final a = MockData.analytics[_selected]!;
    final connected = AppState.connected.contains(_selected);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screen),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(16),
                  Text('Hello, ${MockData.user.firstName}',
                      style: AppText.h1),
                  const Gap(6),
                  Text('Your account performance', style: AppText.subtitle),
                  const Gap(18),
                  PlatformPills(
                    selected: _selected,
                    onChanged: (p) => setState(() {
                      _selected = p;
                      _picked = true;
                    }),
                  ),
                  const Gap(16),
                  if (!connected)
                    _notConnected(context)
                  else ...[
                    _accountRow(a),
                    const Gap(14),
                    Row(
                      children: [
                        Expanded(
                            child: KpiCard(
                                label: a.kpis[0].label,
                                value: a.kpis[0].value)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: KpiCard(
                                label: a.kpis[1].label,
                                value: a.kpis[1].value)),
                      ],
                    ),
                    const Gap(12),
                    Row(
                      children: [
                        Expanded(
                            child: KpiCard(
                                label: a.kpis[2].label,
                                value: a.kpis[2].value)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: KpiCard(
                                label: a.kpis[3].label,
                                value: a.kpis[3].value)),
                      ],
                    ),
                    const Gap(14),
                    ViewsAreaChart(
                      key: ValueKey(_selected),
                      title: a.trendTitle,
                      values: a.trend,
                    ),
                  ],
                  const Gap(16),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.screen, 4, AppSpacing.screen, 12),
            child: PrimaryButton(
                label: 'Upload new content', onPressed: _startUpload),
          ),
        ],
      ),
    );
  }

  Widget _accountRow(PlatformAnalytics a) {
    return Row(
      children: [
        PlatformLogo(platform: a.platform, size: 40),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(a.accountName, style: AppText.title.copyWith(fontSize: 16)),
              const SizedBox(height: 2),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                        text: 'Connected',
                        style: TextStyle(color: AppColors.successText)),
                    TextSpan(
                        text: '  ·  Last synced 2 min ago',
                        style: TextStyle(color: AppColors.successText)),
                  ],
                ),
                style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text('Last 28 days',
              style: AppText.caption.copyWith(fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }

  Widget _notConnected(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.lavender,
        borderRadius: BorderRadius.circular(AppRadius.tile),
      ),
      child: Column(
        children: [
          PlatformLogo(platform: _selected, size: 52),
          const Gap(12),
          Text('${_selected.label} is not connected',
              style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(4),
          Text('Connect it to see analytics.', style: AppText.subtitle),
          const Gap(14),
          PrimaryButton(
            label: 'Connect ${_selected.label}',
            onPressed: () async {
              await go<void>(context, const ConnectAccountsScreen());
              if (mounted) setState(() {});
            },
          ),
        ],
      ),
    );
  }
}
