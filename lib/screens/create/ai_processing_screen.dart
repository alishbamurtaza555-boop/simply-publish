import 'dart:async';

import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/create/ai_result_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class AiProcessingScreen extends StatefulWidget {
  const AiProcessingScreen({super.key});

  @override
  State<AiProcessingScreen> createState() => _AiProcessingScreenState();
}

class _AiProcessingScreenState extends State<AiProcessingScreen> {
  static const double _target = 0.64;
  double _progress = 0;
  Timer? _timer;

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

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Simply AI',
      heading: 'Preparing your video',
      subtitle: '${AppState.primary.label} · ${MockData.projectName}',
      body: Column(
        children: [
          const ThumbPlaceholder(
            variant: ThumbVariant.host,
            aspectRatio: 16 / 9.4,
            duration: MockData.videoDuration,
          ),
          const Gap(14),
          ProgressCard(
            label: 'Analyzing video',
            value: _progress,
            trailing: '${(_progress * 100).round()}%',
          ),
          const Gap(12),
          ...spaced([
            for (final s in MockData.aiSteps)
              ListRowCard(
                leading: const IconBadge(icon: Icons.auto_awesome_outlined),
                title: s.title,
                subtitle: s.status.label,
              ),
          ], 8),
        ],
      ),
      bottom: SecondaryButton(
        label: 'Continue in background',
        onPressed: () => goReplace(context, const AiResultScreen()),
      ),
    );
  }
}
