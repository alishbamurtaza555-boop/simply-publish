import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/create/primary_only_screen.dart';
import 'package:simply_publish/screens/create/select_accounts_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class RepurposeChoiceScreen extends StatefulWidget {
  const RepurposeChoiceScreen({super.key});

  @override
  State<RepurposeChoiceScreen> createState() => _RepurposeChoiceScreenState();
}

class _RepurposeChoiceScreenState extends State<RepurposeChoiceScreen> {
  bool _yes = true;

  @override
  Widget build(BuildContext context) {
    final p = AppState.primary;
    return FlowScaffold(
      navTitle: 'Simply AI',
      heading: 'Reuse your video?',
      subtitle: 'Your original ${p.label} video is ready.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ThumbPlaceholder(
            variant: ThumbVariant.host,
            aspectRatio: 16 / 8.2,
            duration: MockData.videoDuration,
          ),
          const Gap(12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.lavender,
              borderRadius: BorderRadius.circular(AppRadius.tile),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.auto_awesome_outlined,
                    color: AppColors.primary, size: 26),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Would you like me to create short clips for your other connected accounts?',
                    style: AppText.title.copyWith(fontSize: 15.5, height: 1.3),
                  ),
                ),
              ],
            ),
          ),
          const Gap(14),
          SelectableTile(
            leading: const IconBadge(icon: Icons.content_cut_rounded),
            title: 'Yes, create short clips',
            subtitle: 'Choose additional connected accounts',
            selected: _yes,
            onTap: () => setState(() => _yes = true),
          ),
          const Gap(10),
          SelectableTile(
            leading: const IconBadge(icon: Icons.videocam_outlined),
            title: 'No, only ${p.label}',
            subtitle: 'Skip clips and review your original',
            selected: !_yes,
            onTap: () => setState(() => _yes = false),
          ),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Continue',
        onPressed: () {
          AppState.createClips = _yes;
          go(context,
              _yes ? const SelectAccountsScreen() : const PrimaryOnlyScreen());
        },
      ),
    );
  }
}
