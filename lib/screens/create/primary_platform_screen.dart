import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/create/ai_processing_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class PrimaryPlatformScreen extends StatefulWidget {
  const PrimaryPlatformScreen({super.key});

  @override
  State<PrimaryPlatformScreen> createState() => _PrimaryPlatformScreenState();
}

class _PrimaryPlatformScreenState extends State<PrimaryPlatformScreen> {
  late SocialPlatform _selected = AppState.primary;

  String _subtitle(SocialPlatform p) {
    final handle = AppState.account(p).handle;
    switch (p) {
      case SocialPlatform.youtube:
        return '$handle · Full video';
      case SocialPlatform.instagram:
        return '$handle · Reel';
      case SocialPlatform.facebook:
      case SocialPlatform.tiktok:
        return '$handle · Video';
    }
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Create',
      heading: 'Choose primary platform',
      subtitle: 'Where should the original video go?',
      body: Column(
        children: [
          ...spaced([
            for (final p in SocialPlatform.values)
              SelectableTile(
                leading: PlatformLogo(platform: p, size: 40),
                title: p.label,
                subtitle: _subtitle(p),
                selected: _selected == p,
                onTap: () => setState(() => _selected = p),
              ),
          ]),
          const Gap(20),
          const InfoBox('We prepare content according to the selected platform.'),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Prepare for ${_selected.label}',
        onPressed: () {
          AppState.primary = _selected;
          go(context, const AiProcessingScreen());
        },
      ),
    );
  }
}
