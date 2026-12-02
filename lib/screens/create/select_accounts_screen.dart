import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/create/clip_processing_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class SelectAccountsScreen extends StatefulWidget {
  const SelectAccountsScreen({super.key});

  @override
  State<SelectAccountsScreen> createState() => _SelectAccountsScreenState();
}

class _SelectAccountsScreenState extends State<SelectAccountsScreen> {
  late final Set<SocialPlatform> _selected = {
    for (final p in SocialPlatform.values)
      if (p != AppState.primary) p,
  };
  bool _captions = true;
  String _duration = 'Adapt to each selected platform';

  List<SocialPlatform> get _others => [
        for (final p in SocialPlatform.values)
          if (p != AppState.primary) p,
      ];

  Future<void> _pickDuration() async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Clip duration', style: AppText.h2),
            const Gap(12),
            for (final o in const [
              'Adapt to each selected platform',
              'Short · about 30 sec',
              'Medium · about 60 sec',
            ])
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(o, style: AppText.body),
                trailing: o == _duration
                    ? Icon(Icons.check_rounded, color: AppColors.primary)
                    : null,
                onTap: () => Navigator.pop(ctx, o),
              ),
          ],
        ),
      ),
    );
    if (choice != null) setState(() => _duration = choice);
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Simply AI',
      heading: 'Select other accounts',
      subtitle: 'AI will adapt clips for each destination.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...spaced([
            for (final p in _others)
              SelectableTile(
                leading: PlatformLogo(platform: p, size: 40),
                title: p.label,
                subtitle: '${AppState.account(p).handle} · ${p.formatLabel}',
                selected: _selected.contains(p),
                onTap: () => setState(() {
                  _selected.contains(p)
                      ? _selected.remove(p)
                      : _selected.add(p);
                }),
              ),
          ]),
          const Gap(22),
          Text('Clip preferences', style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(12),
          ListRowCard(
            leading: const IconBadge(icon: Icons.content_cut_rounded),
            title: 'AI recommended duration',
            subtitle: _duration,
            onTap: _pickDuration,
            trailing: Text('Edit', style: AppText.link.copyWith(fontSize: 12.5)),
          ),
          const Gap(10),
          ListRowCard(
            leading: const IconBadge(icon: Icons.text_fields_rounded),
            title: 'Automatic captions',
            subtitle: 'Generate subtitles for each clip',
            onTap: () => setState(() => _captions = !_captions),
            trailing: Text(_captions ? 'On' : 'Off',
                style: AppText.caption.copyWith(
                    fontWeight: FontWeight.w800,
                    color: _captions
                        ? AppColors.primary
                        : AppColors.textSecondary)),
          ),
          const Gap(16),
          const InfoBox('Only selected accounts receive generated clips.'),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Find interesting moments',
        onPressed: _selected.isEmpty
            ? null
            : () {
                AppState.clipPlatforms = Set.of(_selected);
                go(context, const ClipProcessingScreen());
              },
      ),
    );
  }
}
