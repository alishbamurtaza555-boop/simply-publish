import 'package:flutter/material.dart';
import 'package:simply_publish/screens/review/publish_queue_screen.dart';
import 'package:simply_publish/screens/review/schedule_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

enum PublishMode { now, schedule, draft }

class PublishDecisionScreen extends StatefulWidget {
  const PublishDecisionScreen({super.key});

  @override
  State<PublishDecisionScreen> createState() => _PublishDecisionScreenState();
}

class _PublishDecisionScreenState extends State<PublishDecisionScreen> {
  PublishMode _mode = PublishMode.now;

  String get _cta {
    switch (_mode) {
      case PublishMode.now:
        return 'Confirm publish';
      case PublishMode.schedule:
        return 'Choose schedule';
      case PublishMode.draft:
        return 'Save as draft';
    }
  }

  void _confirm() {
    switch (_mode) {
      case PublishMode.now:
        go(context, const PublishQueueScreen());
        break;
      case PublishMode.schedule:
        go(context, const ScheduleScreen());
        break;
      case PublishMode.draft:
        final messenger = ScaffoldMessenger.of(context);
        backToShell(context, tab: 1);
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
              const SnackBar(content: Text('Saved as draft in Content')));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final n = AppState.publishPlatforms.length;
    return FlowScaffold(
      navTitle: 'Publish',
      heading: 'When should we post?',
      subtitle: '$n approved version${n == 1 ? '' : 's'} · $n connected account${n == 1 ? '' : 's'}',
      body: Column(
        children: [
          SelectableTile(
            leading: const IconBadge(icon: Icons.videocam_outlined),
            title: 'Publish now',
            subtitle: 'Upload immediately where supported',
            selected: _mode == PublishMode.now,
            onTap: () => setState(() => _mode = PublishMode.now),
          ),
          const Gap(12),
          SelectableTile(
            leading: const IconBadge(icon: Icons.calendar_today_outlined),
            title: 'Schedule for later',
            subtitle: 'Choose a time for each account',
            selected: _mode == PublishMode.schedule,
            onTap: () => setState(() => _mode = PublishMode.schedule),
          ),
          const Gap(12),
          SelectableTile(
            leading: const IconBadge(icon: Icons.folder_open_outlined),
            title: 'Save as draft',
            subtitle: 'Come back and publish later',
            selected: _mode == PublishMode.draft,
            onTap: () => setState(() => _mode = PublishMode.draft),
          ),
          const Gap(22),
          const InfoBox(
              'We will publish only the approved versions to the selected accounts.'),
        ],
      ),
      bottom: PrimaryButton(label: _cta, onPressed: _confirm),
    );
  }
}
