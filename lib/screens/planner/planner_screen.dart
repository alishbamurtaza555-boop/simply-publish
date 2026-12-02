import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/format.dart';
import 'package:simply_publish/widgets/widgets.dart';

class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  int _week = 0; // 0 = 03–09 Dec 2026
  DateTime _selected = DateTime(2026, 12, 3);
  late List<ScheduledPost> _posts = List.of(MockData.scheduledPosts);

  DateTime get _start =>
      DateTime(2026, 12, 3).add(Duration(days: 7 * _week));
  DateTime get _end => _start.add(const Duration(days: 6));

  bool _isPostDay(ScheduledPost p, DateTime d) =>
      p.day == d.day && d.month == 12 && d.year == 2026;

  void _changeWeek(int delta) {
    setState(() {
      _week += delta;
      _selected = _start;
    });
  }

  String get _rangeLabel {
    final s = _start;
    final e = _end;
    if (s.month == e.month) {
      return '${two(s.day)} – ${two(e.day)} ${kMonthsFull[s.month - 1]}';
    }
    return '${two(s.day)} ${kMonthsShort[s.month - 1]} – ${two(e.day)} ${kMonthsShort[e.month - 1]}';
  }

  Future<void> _edit(ScheduledPost post) async {
    final t = await showTimePicker(
        context: context, initialTime: const TimeOfDay(hour: 18, minute: 0));
    if (t == null) return;
    setState(() {
      final i = _posts.indexOf(post);
      _posts[i] = ScheduledPost(
        platform: post.platform,
        title: post.title,
        when: '${two(post.day)} Dec · ${timeShort(t)}',
        day: post.day,
      );
    });
    if (mounted) showSnack(context, '${post.title} rescheduled');
  }

  @override
  Widget build(BuildContext context) {
    final days = [for (var i = 0; i < 7; i++) _start.add(Duration(days: i))];
    final weekPosts = _posts
        .where((p) => days.any((d) => _isPostDay(p, d)))
        .toList();

    return TabPage(
      navTitle: 'Planner',
      heading: '${kMonthsFull[_start.month - 1]} ${_start.year}',
      subtitle: 'Your scheduled content',
      onBack: () => AppState.tab.value = 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.field),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => _changeWeek(-1),
                  icon: Icon(Icons.chevron_left_rounded,
                      color: AppColors.primary),
                ),
                Text(_rangeLabel, style: AppText.title),
                IconButton(
                  onPressed: () => _changeWeek(1),
                  icon: Icon(Icons.chevron_right_rounded,
                      color: AppColors.primary),
                ),
              ],
            ),
          ),
          const Gap(14),
          Row(
            children: [
              for (final d in days)
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selected = d),
                    child: Column(
                      children: [
                        Text(kWeekdays[d.weekday - 1], style: AppText.caption),
                        const Gap(8),
                        Container(
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: d == _selected
                                ? AppColors.primary
                                : AppColors.card,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${d.day}',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                              color: d == _selected
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const Gap(24),
          Text('Upcoming posts', style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(12),
          if (weekPosts.isEmpty)
            const InfoBox('No posts scheduled this week.')
          else
            ...spaced([
              for (final p in weekPosts)
                ListRowCard(
                  leading: PlatformLogo(platform: p.platform, size: 40),
                  title: p.title,
                  subtitle: p.when,
                  selected: _isPostDay(p, _selected),
                  trailing: GestureDetector(
                    onTap: () => _edit(p),
                    child: Text('Edit',
                        style: AppText.link.copyWith(fontSize: 12.5)),
                  ),
                ),
            ]),
        ],
      ),
    );
  }
}
