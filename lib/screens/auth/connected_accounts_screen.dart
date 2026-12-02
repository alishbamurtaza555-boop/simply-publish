import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/auth/oauth_handoff_screen.dart';
import 'package:simply_publish/screens/main_shell.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class ConnectedAccountsScreen extends StatefulWidget {
  /// True when shown at the end of onboarding (button opens the dashboard).
  final bool fromSetup;

  const ConnectedAccountsScreen({super.key, this.fromSetup = false});

  @override
  State<ConnectedAccountsScreen> createState() =>
      _ConnectedAccountsScreenState();
}

class _ConnectedAccountsScreenState extends State<ConnectedAccountsScreen> {
  Future<void> _connect(SocialPlatform p) async {
    await go<void>(context, OAuthHandoffScreen(platform: p));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Accounts',
      heading: 'Your accounts',
      subtitle: 'Manage the destinations you have connected.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...spaced([
            for (final a in MockData.accounts)
              ListRowCard(
                leading: PlatformLogo(platform: a.platform, size: 40),
                title: a.platform.label,
                subtitle: a.handle,
                onTap: AppState.connected.contains(a.platform)
                    ? null
                    : () => _connect(a.platform),
                trailing: AppState.connected.contains(a.platform)
                    ? const SuccessLabel('Connected')
                    : Text('Connect',
                        style: AppText.link.copyWith(fontSize: 12.5)),
              ),
          ]),
          const Gap(20),
          const InfoBox('Available permissions can differ by platform.'),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Go to dashboard',
        onPressed: () {
          if (widget.fromSetup) {
            goRoot(context, const MainShell());
          } else {
            Navigator.pop(context);
          }
        },
      ),
    );
  }
}
