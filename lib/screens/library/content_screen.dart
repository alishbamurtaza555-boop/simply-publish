import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/library/project_detail_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class ContentScreen extends StatefulWidget {
  const ContentScreen({super.key});

  @override
  State<ContentScreen> createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen> {
  static const _filters = ['All', 'Drafts', 'Scheduled', 'Published'];
  int _filter = 0;
  String _query = '';

  List<ContentProject> get _projects {
    final all = [MockData.mainProject, ...MockData.otherProjects];
    return all.where((p) {
      final matchesQuery =
          p.title.toLowerCase().contains(_query.trim().toLowerCase());
      final matchesFilter = switch (_filter) {
        1 => p.status == PublishStatus.draft,
        2 => p.status == PublishStatus.scheduled,
        3 => p.status == PublishStatus.published,
        _ => true,
      };
      return matchesQuery && matchesFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final projects = _projects;
    return TabPage(
      navTitle: 'Content',
      heading: 'Your content',
      subtitle: 'Manage drafts, schedules and published posts.',
      onBack: () => AppState.tab.value = 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SearchField(
            hint: 'Search your content',
            onChanged: (v) => setState(() => _query = v),
          ),
          const Gap(14),
          Wrap(
            spacing: 8,
            children: [
              for (var i = 0; i < _filters.length; i++)
                FilterChipPill(
                  label: _filters[i],
                  selected: _filter == i,
                  onTap: () => setState(() => _filter = i),
                ),
            ],
          ),
          const Gap(22),
          SectionHeader(
            'Recent projects',
            action: 'Filter',
            onAction: () => showInfoSheet(context,
                title: 'Filter',
                body:
                    'Use the chips above to show drafts, scheduled or published projects, or search by title.'),
          ),
          const Gap(12),
          if (projects.isEmpty)
            const InfoBox('No projects match your search.')
          else
            ...spaced([
              for (final p in projects)
                p.versions.isNotEmpty ? _bigCard(context, p) : _row(context, p),
            ], 16),
        ],
      ),
    );
  }

  Widget _bigCard(BuildContext context, ContentProject p) {
    return GestureDetector(
      onTap: () => go(context, ProjectDetailScreen(project: p)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ThumbPlaceholder(
            variant: p.thumb,
            aspectRatio: 16 / 8.6,
            overlayTitle: 'WORTH IT?',
            overlaySubtitle: 'SMARTPHONE REVIEW',
          ),
          const Gap(10),
          Text(p.title, style: AppText.h2.copyWith(fontSize: 19)),
          const Gap(4),
          Text(p.subtitle,
              style: TextStyle(
                  color: AppColors.successText,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, ContentProject p) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => showSnack(context, '${p.title} · ${p.status.label}'),
      child: Row(
        children: [
          ThumbPlaceholder(
              variant: p.thumb, width: 88, height: 64, radius: 10),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.title, style: AppText.title),
                const SizedBox(height: 3),
                Text(p.subtitle, style: AppText.caption),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded,
              color: AppColors.textSecondary),
        ],
      ),
    );
  }
}
