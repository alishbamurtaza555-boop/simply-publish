import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'buttons.dart';
import 'flow_scaffold.dart';
import 'glass.dart';

/// Vertical spacer shorthand.
class Gap extends StatelessWidget {
  final double h;

  const Gap(this.h, {super.key});

  @override
  Widget build(BuildContext context) => SizedBox(height: h);
}

/// Inserts [gap] between items of a column.
List<Widget> spaced(List<Widget> items, [double gap = 10]) {
  final out = <Widget>[];
  for (var i = 0; i < items.length; i++) {
    if (i > 0) out.add(SizedBox(height: gap));
    out.add(items[i]);
  }
  return out;
}

void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Simple bottom sheet with a title, text and a "Got it" button.
Future<void> showInfoSheet(
  BuildContext context, {
  required String title,
  required String body,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppText.h2),
          const Gap(8),
          Text(body, style: AppText.subtitle),
          const Gap(20),
          PrimaryButton(label: 'Got it', onPressed: () => Navigator.pop(ctx)),
        ],
      ),
    ),
  );
}

/// Bottom sheet with one editable text field. Returns the new text or null.
Future<String?> showEditSheet(
  BuildContext context, {
  required String title,
  required String initial,
  int maxLines = 3,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) => _EditSheet(title: title, initial: initial, maxLines: maxLines),
  );
}

class _EditSheet extends StatefulWidget {
  final String title;
  final String initial;
  final int maxLines;

  const _EditSheet(
      {required this.title, required this.initial, required this.maxLines});

  @override
  State<_EditSheet> createState() => _EditSheetState();
}

class _EditSheetState extends State<_EditSheet> {
  late final TextEditingController _c =
      TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title, style: AppText.h2),
          const Gap(14),
          TextField(
            controller: _c,
            maxLines: widget.maxLines,
            autofocus: true,
            style: AppText.body,
          ),
          const Gap(16),
          PrimaryButton(
            label: 'Save changes',
            onPressed: () => Navigator.pop(context, _c.text.trim()),
          ),
        ],
      ),
    );
  }
}

/// Body for bottom-nav tabs: same look as FlowScaffold but without a Scaffold
/// (the shell supplies it) and with an optional back arrow.
class TabPage extends StatelessWidget {
  final String? navTitle;
  final String heading;
  final String? subtitle;
  final Widget child;
  final VoidCallback? onBack;

  const TabPage({
    super.key,
    this.navTitle,
    required this.heading,
    this.subtitle,
    required this.child,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 52,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (onBack != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: BackGlassButton(onTap: onBack!),
                    ),
                  ),
                if (navTitle != null)
                  Text(navTitle!,
                      style:
                          AppText.caption.copyWith(fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(8),
                  FadeSlideIn(child: GradientHeading(heading)),
                  if (subtitle != null) ...[
                    const Gap(6),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 90),
                      child: Text(subtitle!, style: AppText.subtitle),
                    ),
                  ],
                  const Gap(22),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 180),
                    dy: 28,
                    child: child,
                  ),
                  const Gap(16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
