import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/auth/connected_accounts_screen.dart';
import 'package:simply_publish/screens/auth/oauth_handoff_screen.dart';
import 'package:simply_publish/screens/main_shell.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

/// Setup step: choose which platforms to connect.
class ConnectAccountsScreen extends StatefulWidget {
  const ConnectAccountsScreen({super.key});

  @override
  State<ConnectAccountsScreen> createState() => _ConnectAccountsScreenState();
}

class _ConnectAccountsScreenState extends State<ConnectAccountsScreen> {
  Future<void> _connect(SocialPlatform p) async {
    if (AppState.connected.contains(p)) return;
    await go<void>(context, OAuthHandoffScreen(platform: p));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final any = AppState.hasAccounts;
    return FlowScaffold(
      navTitle: 'Setup',
      heading: 'Connect your accounts',
      subtitle: 'Choose where you want to publish.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...spaced([
            for (final p in SocialPlatform.values)
              ListRowCard(
                leading: PlatformLogo(platform: p, size: 40),
                title: p.label,
                subtitle: 'Connect using official authorization',
                onTap: () => _connect(p),
                trailing: AppState.connected.contains(p)
                    ? const SuccessLabel('Connected')
                    : Text('Connect',
                        style: AppText.link.copyWith(fontSize: 12.5)),
              ),
          ]),
          const Gap(20),
          const InfoBox('We never ask for your social media password.'),
        ],
      ),
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            label: 'Continue',
            onPressed: any
                ? () => go(context, const ConnectedAccountsScreen(fromSetup: true))
                : null,
          ),
          const Gap(4),
          LinkButton(
            label: 'Skip for now',
            onPressed: () => goRoot(context, const MainShell()),
          ),
        ],
      ),
    );
  }
}
