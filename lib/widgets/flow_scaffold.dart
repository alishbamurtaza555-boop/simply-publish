import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'glass.dart';

/// Standard sub-screen layout from the mockups:
///   [<-]  small centered title
///   Big heading
///   grey subtitle
///   scrollable body
///   pinned bottom actions
class FlowScaffold extends StatelessWidget {
  final String? navTitle;
  final String heading;
  final String? subtitle;
  final Widget body;
  final Widget? bottom;
  final bool showBack;
  final VoidCallback? onBack;
  final Widget? bottomNav;

  const FlowScaffold({
    super.key,
    this.navTitle,
    required this.heading,
    this.subtitle,
    required this.body,
    this.bottom,
    this.showBack = true,
    this.onBack,
    this.bottomNav,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      bottomNavigationBar: bottomNav,
      body: AuroraBackground(
        child: SafeArea(
        bottom: bottomNav == null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TopBar(
              title: navTitle,
              showBack: showBack,
              onBack: onBack ?? () => Navigator.maybePop(context),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screen),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    FadeSlideIn(child: GradientHeading(heading)),
                    if (subtitle != null) ...[
                      const SizedBox(height: 6),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 90),
                        child: Text(subtitle!, style: AppText.subtitle),
                      ),
                    ],
                    const SizedBox(height: 22),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 180),
                      dy: 28,
                      child: body,
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            if (bottom != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screen, 8, AppSpacing.screen, 16),
                child: bottom!,
              ),
          ],
        ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final String? title;
  final bool showBack;
  final VoidCallback onBack;

  const _TopBar(
      {required this.title, required this.showBack, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (showBack)
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: BackGlassButton(onTap: onBack),
              ),
            ),
          if (title != null)
            Text(title!,
                style: AppText.caption
                    .copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// Two-up row helper for buttons like "Edit" ... "Regenerate".
class SplitActions extends StatelessWidget {
  final String left;
  final String right;
  final VoidCallback? onLeft;
  final VoidCallback? onRight;

  const SplitActions({
    super.key,
    required this.left,
    required this.right,
    this.onLeft,
    this.onRight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
            onTap: onLeft, child: Text(left, style: AppText.link)),
        GestureDetector(
            onTap: onRight, child: Text(right, style: AppText.link)),
      ],
    );
  }
}

/// Big screen heading with a subtle ink-to-violet gradient.
class GradientHeading extends StatelessWidget {
  final String text;

  const GradientHeading(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (r) => LinearGradient(
        colors: AppColors.headGradient,
      ).createShader(r),
      child: Text(text, style: AppText.h1.copyWith(color: Colors.white)),
    );
  }
}

/// Round frosted-glass back button.
class BackGlassButton extends StatelessWidget {
  final VoidCallback onTap;

  const BackGlassButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: GlassBox(
        radius: 20,
        blur: 10,
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: Center(
          child: Icon(Icons.arrow_back_rounded,
              color: AppColors.textPrimary, size: 20),
        ),
      ),
    );
  }
}
