import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/create/thumbnail_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class ReviewClipsScreen extends StatefulWidget {
  const ReviewClipsScreen({super.key});

  @override
  State<ReviewClipsScreen> createState() => _ReviewClipsScreenState();
}

class _ReviewClipsScreenState extends State<ReviewClipsScreen> {
  late List<ClipSuggestion> _clips = [
    for (final c in MockData.clips)
      if (AppState.clipPlatforms.contains(c.platform) &&
          c.platform != AppState.primary)
        c,
  ];

  int get _count => _clips.where((c) => c.selected).length;

  void _toggle(int i) =>
      setState(() => _clips[i] = _clips[i].copyWith(selected: !_clips[i].selected));

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Simply AI',
      heading: 'Choose your clips',
      subtitle: 'Preview, adjust or remove suggested segments.',
      body: Column(
        children: [
          ...spaced([
            for (var i = 0; i < _clips.length; i++) _clipCard(i),
          ]),
          const Gap(16),
          const InfoBox('Each selected clip receives its own caption and hashtags.'),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Prepare $_count selected clip${_count == 1 ? '' : 's'}',
        onPressed: _count == 0
            ? null
            : () {
                // Only selected clips continue to review.
                AppState.clipPlatforms = {
                  for (final c in _clips)
                    if (c.selected) c.platform,
                };
                go(context, const ThumbnailScreen());
              },
      ),
    );
  }

  Widget _clipCard(int i) {
    final c = _clips[i];
    return AppCard(
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ThumbPlaceholder(
              variant: c.thumb, width: 82, height: 118, radius: 10),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    PlatformLogo(platform: c.platform, size: 22),
                    const SizedBox(width: 6),
                    Text(c.platform.label, style: AppText.caption),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => _toggle(i),
                      child: CheckCircle(checked: c.selected),
                    ),
                  ],
                ),
                const Gap(6),
                Text(c.title, style: AppText.h2.copyWith(fontSize: 16)),
                const Gap(4),
                Text('${c.range} · ${c.seconds} sec', style: AppText.caption),
                const Gap(10),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => showSnack(context, 'Previewing ${c.title}'),
                      child: Text('Preview',
                          style: AppText.link.copyWith(fontSize: 12.5)),
                    ),
                    Text('  ·  ',
                        style: AppText.link.copyWith(fontSize: 12.5)),
                    GestureDetector(
                      onTap: () => showSnack(
                          context, 'Trim handles open here (${c.range})'),
                      child: Text('Trim',
                          style: AppText.link.copyWith(fontSize: 12.5)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
