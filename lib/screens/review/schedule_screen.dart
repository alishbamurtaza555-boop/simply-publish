import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/format.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  late final List<SocialPlatform> _platforms = AppState.publishPlatforms;
  late final Map<SocialPlatform, DateTime> _dates = {
    for (var i = 0; i < _platforms.length; i++)
      _platforms[i]: DateTime(2026, 12, 3 + i),
  };
  late final Map<SocialPlatform, TimeOfDay> _times = {
    for (var i = 0; i < _platforms.length; i++)
      _platforms[i]: TimeOfDay(hour: const [18, 20, 17, 19][i % 4], minute: 0),
  };

  Future<void> _edit(SocialPlatform p) async {
    final date = await showDatePicker(
      context: context,
      initialDate: _dates[p]!,
      firstDate: DateTime(2026, 12, 2),
      lastDate: DateTime(2027, 12, 31),
    );
    if (date == null || !mounted) return;
    final time =
        await showTimePicker(context: context, initialTime: _times[p]!);
    if (time == null) return;
    setState(() {
      _dates[p] = date;
      _times[p] = time;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Publish',
      heading: 'Schedule your posts',
      subtitle: 'Choose date and time for each destination.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Timezone',
              style: AppText.label.copyWith(color: AppColors.textPrimary)),
          const Gap(8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.field),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(MockData.timezone, style: AppText.body),
          ),
          const Gap(14),
          ...spaced([
            for (final p in _platforms)
              AppCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                child: Row(
                  children: [
                    PlatformLogo(platform: p, size: 42),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.label, style: AppText.title.copyWith(fontSize: 16)),
                          const SizedBox(height: 3),
                          Text(formatSchedule(_dates[p]!, _times[p]!),
                              style: AppText.subtitle),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _edit(p),
                      child: Text('Edit',
                          style: AppText.link.copyWith(fontSize: 12.5)),
                    ),
                  ],
                ),
              ),
          ], 12),
          const Gap(16),
          const InfoBox('Posts are scheduled in your selected timezone.'),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Confirm schedule',
        onPressed: () {
          final messenger = ScaffoldMessenger.of(context);
          final n = _platforms.length;
          backToShell(context, tab: 3);
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(
                content: Text('$n post${n == 1 ? '' : 's'} scheduled')));
        },
      ),
    );
  }
}
