import 'dart:async';

import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/create/review_clips_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class ClipProcessingScreen extends StatefulWidget {
  const ClipProcessingScreen({super.key});

  @override
  State<ClipProcessingScreen> createState() => _ClipProcessingScreenState();
}

class _ClipProcessingScreenState extends State<ClipProcessingScreen> {
  static const double _target = 0.78;
  double _progress = 0;
  Timer? _timer;

  static const _notes = {
    SocialPlatform.instagram: 'Camera test · Reframing',
    SocialPlatform.tiktok: 'Gaming test · Adding subtitles',
    SocialPlatform.facebook: 'Unboxing · Writing caption',
  };

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 40), (t) {
      if (!mounted) return;
      setState(() => _progress = (_progress + 0.01).clamp(0.0, _target));
      if (_progress >= _target) t.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  List<SocialPlatform> get _targets => [
        for (final p in SocialPlatform.values)
          if (AppState.clipPlatforms.contains(p) && p != AppState.primary) p,
      ];

  String get _targetNames {
    final names = _targets.map((p) => p.label).toList();
    if (names.length <= 1) return names.join();
    return '${names.sublist(0, names.length - 1).join(', ')} and ${names.last}';
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Simply AI',
      heading: 'Creating your clips',
      subtitle: _targetNames,
      body: Column(
        children: [
          ProgressCard(
            label: 'Finding the best moments',
            value: _progress,
            leading: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                  color: AppColors.primary, shape: BoxShape.circle),
              child: const Icon(Icons.content_cut_rounded,
                  color: Colors.white, size: 28),
            ),
          ),
          const Gap(14),
          ...spaced([
            for (final p in _targets)
              ListRowCard(
                leading: const IconBadge(icon: Icons.videocam_outlined),
                title: '${p.label} ${p == SocialPlatform.tiktok ? 'video' : 'Reel'}',
                subtitle: _notes[p],
              ),
          ]),
          const Gap(14),
          const InfoBox(
              'You can leave this screen. We will notify you when clips are ready.'),
        ],
      ),
      bottom: SecondaryButton(
        label: 'Continue in background',
        onPressed: () => goReplace(context, const ReviewClipsScreen()),
      ),
    );
  }
}
