import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/review/ready_to_publish_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

/// Platform-specific preview tabs with Approve / Edit / Regenerate.
class PreviewScreen extends StatefulWidget {
  const PreviewScreen({super.key});

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  late final List<SocialPlatform> _platforms = AppState.publishPlatforms;
  final Set<SocialPlatform> _approved = {};
  final Map<SocialPlatform, String> _captions = {};
  final Set<SocialPlatform> _usingAlt = {};
  int _index = 0;
  bool _busy = false;

  static const _altTitle = 'Smartphone Review: Is It Worth the Money?';
  static const _altCaptions = {
    SocialPlatform.instagram:
        'Daylight or low light, this camera held up. See the full test!',
    SocialPlatform.facebook:
        'Everything in the box, plus my first impressions of the design.',
    SocialPlatform.tiktok:
        'Gaming on this phone for real. Does it stay smooth?',
    SocialPlatform.youtube:
        'A complete hands-on review of camera, gaming and battery life.',
  };

  SocialPlatform get _current => _platforms[_index];
  bool get _isPrimary => _current == AppState.primary;
  bool get _allApproved => _approved.length == _platforms.length;

  String get _caption {
    final p = _current;
    if (_captions.containsKey(p)) return _captions[p]!;
    if (_usingAlt.contains(p)) return _altCaptions[p]!;
    return AppState.version(p).caption;
  }

  String get _titleText =>
      _usingAlt.contains(_current) ? _altTitle : AppState.title;

  Future<void> _edit() async {
    final text = await showEditSheet(
      context,
      title: _isPrimary ? 'Edit title' : 'Edit caption',
      initial: _isPrimary ? _titleText : _caption,
      maxLines: _isPrimary ? 2 : 4,
    );
    if (text == null || text.isEmpty) return;
    setState(() {
      if (_isPrimary) {
        AppState.title = text;
        _usingAlt.remove(_current);
      } else {
        _captions[_current] = text;
      }
      _approved.remove(_current);
    });
  }

  Future<void> _regenerate() async {
    setState(() => _busy = true);
    showSnack(context, 'AI is regenerating the ${_current.label} version…');
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {
      _captions.remove(_current);
      _usingAlt.contains(_current)
          ? _usingAlt.remove(_current)
          : _usingAlt.add(_current);
      _approved.remove(_current);
      _busy = false;
    });
  }

  void _approve() {
    final p = _current;
    setState(() => _approved.add(p));
    if (_allApproved) {
      go(context, const ReadyToPublishScreen());
      return;
    }
    showSnack(context, '${p.label} version approved');
    final next = _platforms.indexWhere((x) => !_approved.contains(x));
    if (next != -1) setState(() => _index = next);
  }

  Widget _label(String t) => Text(t, style: AppText.label);

  Widget _tabs() {
    return Row(
      children: [
        for (var i = 0; i < _platforms.length; i++)
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: i == _platforms.length - 1 ? 0 : 8),
              child: GestureDetector(
                onTap: () => setState(() => _index = i),
                child: Container(
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == _index ? AppColors.primary : AppColors.card,
                    borderRadius: BorderRadius.circular(AppRadius.field),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_approved.contains(_platforms[i])) ...[
                        Icon(Icons.check_circle_rounded,
                            size: 13,
                            color: i == _index
                                ? Colors.white
                                : AppColors.success),
                        const SizedBox(width: 3),
                      ],
                      Flexible(
                        child: Text(
                          _platforms[i].label,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: i == _index
                                ? Colors.white
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _primaryContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ThumbPlaceholder(
          variant: ThumbVariant.host,
          aspectRatio: 16 / 9.2,
          overlayTitle: 'WORTH IT?',
          overlaySubtitle: 'SMARTPHONE REVIEW',
        ),
        const Gap(14),
        _label('Title'),
        const Gap(4),
        Text(_titleText, style: AppText.h2.copyWith(fontSize: 17)),
        const Gap(14),
        _label('Description'),
        const Gap(4),
        Text(AppState.description, style: AppText.body),
        const Gap(12),
        _label('Tags & SEO keywords'),
        const Gap(8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [for (final t in AppState.tags) TagChip(t)],
        ),
        const Gap(14),
        const InfoBox('Thumbnail, subtitles and chapters are ready.',
            tone: InfoTone.success),
      ],
    );
  }

  Widget _clipContent() {
    final v = AppState.version(_current);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: ThumbPlaceholder(
            variant: v.thumb,
            width: 176,
            height: 270,
            duration: v.duration,
            bottomLabel: v.title,
          ),
        ),
        const Gap(14),
        _label('Caption'),
        const Gap(4),
        Text(_caption, style: AppText.body),
        const Gap(14),
        _label('Hashtags & keywords'),
        const Gap(4),
        Text(
          v.hashtags.join(' '),
          style: AppText.body.copyWith(
              color: AppColors.primary, fontWeight: FontWeight.w700),
        ),
        const Gap(14),
        const InfoBox('Vertical format, captions and cover prepared.',
            tone: InfoTone.success),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = _current;
    final alreadyApproved = _approved.contains(p);

    return FlowScaffold(
      navTitle: 'Review',
      heading: 'Preview your content',
      subtitle: '${MockData.projectName} · Platform-specific version',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _tabs(),
          const Gap(14),
          _isPrimary ? _primaryContent() : _clipContent(),
          const Gap(14),
          SplitActions(
            left: 'Edit',
            right: _busy ? 'Regenerating…' : 'Regenerate',
            onLeft: _busy ? null : _edit,
            onRight: _busy ? null : _regenerate,
          ),
        ],
      ),
      bottom: PrimaryButton(
        label: _allApproved
            ? 'Continue to publish'
            : alreadyApproved
                ? '${p.label} approved ✓'
                : 'Approve ${p.label} version',
        onPressed: _busy
            ? null
            : alreadyApproved && !_allApproved
                ? () {
                    final next =
                        _platforms.indexWhere((x) => !_approved.contains(x));
                    if (next != -1) setState(() => _index = next);
                  }
                : _approve,
      ),
    );
  }
}
