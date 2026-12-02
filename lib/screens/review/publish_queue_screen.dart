import 'dart:async';

import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/review/all_published_screen.dart';
import 'package:simply_publish/screens/review/retry_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class PublishQueueScreen extends StatefulWidget {
  const PublishQueueScreen({super.key});

  @override
  State<PublishQueueScreen> createState() => _PublishQueueScreenState();
}

class _PublishQueueScreenState extends State<PublishQueueScreen> {
  late List<PlatformVersion> _items = [
    for (final p in AppState.publishPlatforms)
      MockData.publishQueue.firstWhere((v) => v.platform == p),
  ];
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Simulate the in-flight upload finishing.
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _items = [
          for (final v in _items)
            v.status == PublishStatus.uploading
                ? v.copyWith(status: PublishStatus.published)
                : v,
        ];
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  int get _done =>
      _items.where((v) => v.status == PublishStatus.published).length;
  bool get _hasFailed =>
      _items.any((v) => v.status == PublishStatus.needsAttention);
  bool get _stillUploading =>
      _items.any((v) => v.status == PublishStatus.uploading);

  @override
  Widget build(BuildContext context) {
    final failed = _items.where((v) => v.status == PublishStatus.needsAttention);

    return FlowScaffold(
      navTitle: 'Planner',
      heading: 'Publishing status',
      subtitle: '${MockData.projectName} · Publish now',
      body: Column(
        children: [
          ProgressCard(
            label: '$_done of ${_items.length} published',
            value: _items.isEmpty ? 0 : _done / _items.length,
          ),
          const Gap(14),
          ...spaced([
            for (final v in _items)
              ListRowCard(
                leading: PlatformLogo(platform: v.platform, size: 40),
                title: v.title,
                subtitle: v.platform.label,
                trailing: StatusLabel(v.status),
              ),
          ]),
          const Gap(18),
          if (_hasFailed)
            InfoBox(
                '${failed.first.platform.label} authorization expired. Reconnect to retry.',
                tone: InfoTone.warning)
          else if (!_stillUploading)
            const InfoBox('Everything is live.', tone: InfoTone.success),
        ],
      ),
      bottom: PrimaryButton(
        label: _hasFailed
            ? 'View failed post'
            : _stillUploading
                ? 'Publishing…'
                : 'View published posts',
        onPressed: _hasFailed
            ? () => go(context, const RetryScreen())
            : _stillUploading
                ? null
                : () => goReplace(context, const AllPublishedScreen()),
      ),
    );
  }
}
