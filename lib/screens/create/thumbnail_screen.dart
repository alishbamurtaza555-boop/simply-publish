import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/review/preview_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class _ThumbOption {
  String title;
  final String subtitle;
  final String caption;
  final ThumbVariant variant;

  _ThumbOption(this.title, this.subtitle, this.caption, this.variant);
}

class ThumbnailScreen extends StatefulWidget {
  const ThumbnailScreen({super.key});

  @override
  State<ThumbnailScreen> createState() => _ThumbnailScreenState();
}

class _ThumbnailScreenState extends State<ThumbnailScreen> {
  final List<_ThumbOption> _options = [
    _ThumbOption('WORTH IT?', 'SMARTPHONE REVIEW', 'Host close-up',
        ThumbVariant.host),
    _ThumbOption(
        'CAMERA TEST', 'AHMED TECH', 'Camera detail', ThumbVariant.camera),
    _ThumbOption(
        'FULL REVIEW', 'AHMED TECH', 'Full review', ThumbVariant.host),
  ];
  int _selected = 0;

  Future<void> _edit() async {
    final text = await showEditSheet(context,
        title: 'Edit thumbnail text',
        initial: _options[_selected].title,
        maxLines: 1);
    if (text != null && text.isNotEmpty) {
      setState(() => _options[_selected].title = text.toUpperCase());
    }
  }

  void _regenerate() {
    setState(() => _selected = (_selected + 1) % _options.length);
    showSnack(context, 'AI generated another design');
  }

  @override
  Widget build(BuildContext context) {
    final others = [
      for (var i = 0; i < _options.length; i++)
        if (i != _selected) i,
    ];
    final sel = _options[_selected];

    return FlowScaffold(
      navTitle: 'Review',
      heading: 'Choose a thumbnail',
      subtitle: '${AppState.primary.label} · AI-generated variations',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ThumbPlaceholder(
            variant: sel.variant,
            aspectRatio: 16 / 9,
            overlayTitle: sel.title,
            overlaySubtitle: sel.subtitle,
            badge: 'Selected',
          ),
          const Gap(12),
          Row(
            children: [
              for (var k = 0; k < others.length; k++) ...[
                if (k > 0) const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selected = others[k]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ThumbPlaceholder(
                          variant: _options[others[k]].variant,
                          aspectRatio: 16 / 9.4,
                          bottomLabel: _options[others[k]].title,
                          radius: 12,
                        ),
                        const Gap(6),
                        Text(_options[others[k]].caption,
                            style: AppText.caption.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
          const Gap(20),
          Text('Fine-tune your design',
              style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(12),
          ListRowCard(
            leading: const IconBadge(icon: Icons.image_outlined),
            title: 'Edit thumbnail',
            subtitle: 'Change text, image or colors',
            onTap: _edit,
            trailing: Icon(Icons.chevron_right_rounded,
                color: AppColors.textSecondary),
          ),
          const Gap(10),
          ListRowCard(
            leading: const IconBadge(icon: Icons.auto_awesome_outlined),
            title: 'Regenerate',
            subtitle: 'Try another AI design',
            onTap: _regenerate,
            trailing: Icon(Icons.chevron_right_rounded,
                color: AppColors.textSecondary),
          ),
        ],
      ),
      bottom: PrimaryButton(
        label: 'Use selected thumbnail',
        onPressed: () => go(context, const PreviewScreen()),
      ),
    );
  }
}
