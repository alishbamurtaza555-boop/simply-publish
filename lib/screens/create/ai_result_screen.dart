import 'package:flutter/material.dart';
import 'package:simply_publish/models/content_models.dart';
import 'package:simply_publish/models/social_platform.dart';
import 'package:simply_publish/screens/create/repurpose_choice_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class AiResultScreen extends StatefulWidget {
  const AiResultScreen({super.key});

  @override
  State<AiResultScreen> createState() => _AiResultScreenState();
}

class _AiResultScreenState extends State<AiResultScreen> {
  late final TextEditingController _title =
      TextEditingController(text: AppState.title);
  late final TextEditingController _desc =
      TextEditingController(text: AppState.description);
  late final TextEditingController _tags =
      TextEditingController(text: AppState.tags.join(', '));
  bool _editing = false;

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    _tags.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    if (_editing) {
      setState(() {
        AppState.title = _title.text.trim().isEmpty
            ? AppState.title
            : _title.text.trim();
        AppState.description = _desc.text.trim();
        AppState.tags = _tags.text
            .split(',')
            .map((t) => t.trim())
            .where((t) => t.isNotEmpty)
            .toList();
        _editing = false;
      });
      showSnack(context, 'Details updated');
    } else {
      setState(() => _editing = true);
    }
  }

  Widget _label(String t) => Text(t, style: AppText.label);

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Simply AI',
      heading: '${AppState.primary.label} content ready',
      subtitle: 'AI prepared your original video.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ThumbPlaceholder(
            variant: ThumbVariant.host,
            aspectRatio: 16 / 9.4,
            overlayTitle: 'WORTH IT?',
            overlaySubtitle: 'SMARTPHONE REVIEW',
          ),
          const Gap(14),
          SectionHeader('Generated details',
              action: _editing ? 'Done' : 'Edit', onAction: _toggleEdit),
          const Gap(10),
          _label('Title'),
          const Gap(4),
          if (_editing)
            TextField(controller: _title, style: AppText.body, maxLines: 2)
          else
            Text(AppState.title, style: AppText.h2.copyWith(fontSize: 17)),
          const Gap(14),
          _label('Description'),
          const Gap(4),
          if (_editing)
            TextField(controller: _desc, style: AppText.body, maxLines: 3)
          else
            Text(AppState.description, style: AppText.body),
          const Gap(14),
          _label('Tags & search keywords'),
          const Gap(8),
          if (_editing)
            TextField(
              controller: _tags,
              style: AppText.body,
              decoration:
                  const InputDecoration(hintText: 'Comma-separated tags'),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final t in AppState.tags) TagChip(t)],
            ),
          const Gap(14),
          const InfoBox('Subtitles and video chapters prepared.',
              tone: InfoTone.success),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Continue',
        onPressed: () => go(context, const RepurposeChoiceScreen()),
      ),
    );
  }
}
