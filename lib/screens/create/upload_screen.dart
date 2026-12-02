import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/create/primary_platform_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  late final TextEditingController _instructions =
      TextEditingController(text: AppState.aiInstructions);
  bool _hasReference = false;

  @override
  void dispose() {
    _instructions.dispose();
    super.dispose();
  }

  void _toggleReference() {
    setState(() => _hasReference = !_hasReference);
    showSnack(context,
        _hasReference ? 'Reference image added' : 'Reference image removed');
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Create',
      heading: 'Upload content',
      subtitle: 'Add your original video to get started.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ThumbPlaceholder(
            variant: ThumbVariant.host,
            aspectRatio: 16 / 9.4,
            duration: MockData.videoDuration,
          ),
          const Gap(12),
          ListRowCard(
            leading: const IconBadge(icon: Icons.videocam_outlined),
            title: MockData.videoFile,
            subtitle: MockData.videoMeta,
            trailing: Text('Ready', style: AppText.caption),
          ),
          const Gap(20),
          SectionHeader('Optional references',
              action: _hasReference ? 'Remove' : 'Add',
              onAction: _toggleReference),
          const Gap(10),
          ListRowCard(
            leading: const IconBadge(icon: Icons.image_outlined),
            title: 'Reference images',
            subtitle: _hasReference
                ? '1 image added'
                : 'Add a photo or thumbnail reference',
            trailing: Icon(
                _hasReference ? Icons.check_rounded : Icons.add_rounded,
                color:
                    _hasReference ? AppColors.primary : AppColors.textSecondary,
                size: 20),
            onTap: _toggleReference,
          ),
          const Gap(18),
          AppTextField(
            label: 'Instructions for AI',
            controller: _instructions,
            maxLines: 3,
          ),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Continue',
        onPressed: () {
          AppState.aiInstructions = _instructions.text.trim();
          go(context, const PrimaryPlatformScreen());
        },
      ),
    );
  }
}
