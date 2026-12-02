import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/widgets/widgets.dart';

class ProjectDetailScreen extends StatelessWidget {
  final ContentProject project;

  const ProjectDetailScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Content',
      heading: project.title,
      subtitle: 'Original video and all generated versions',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ThumbPlaceholder(
            variant: project.thumb,
            aspectRatio: 16 / 8.2,
            duration: MockData.videoDuration,
          ),
          const Gap(22),
          Text('Platform versions', style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(12),
          ...spaced([
            for (final v in project.versions)
              ListRowCard(
                leading: PlatformLogo(platform: v.platform, size: 40),
                title: v.platform.label,
                subtitle: v.title,
                trailing: Text(v.status.label,
                    style: AppText.link.copyWith(fontSize: 12)),
                onTap: () => showSnack(
                    context, '${v.platform.label} · ${v.format} · ${v.duration}'),
              ),
          ]),
        ],
      ),
      bottom: SecondaryButton(
        label: 'View original video',
        onPressed: () =>
            showSnack(context, 'Opening ${MockData.videoFile} (mock player)'),
      ),
    );
  }
}
