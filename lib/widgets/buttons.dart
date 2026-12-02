import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'glass.dart';

/// Full-width raised 3D purple CTA with gloss, edge and glow.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const PrimaryButton({super.key, required this.label, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return PressScale(
      onTap: onPressed,
      builder: (context, pressed) => AnimatedContainer(
        duration: const Duration(milliseconds: 110),
        width: double.infinity,
        height: 54,
        margin: EdgeInsets.only(top: pressed ? 3 : 0, bottom: pressed ? 0 : 3),
        alignment: Alignment.center,
        decoration: enabled
            ? raisedPurple(AppRadius.field + 2, pressed: pressed)
            : BoxDecoration(
                color: AppColors.lavenderDeep,
                borderRadius: BorderRadius.circular(AppRadius.field + 2),
              ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (enabled)
              // glossy top highlight
              Positioned(
                left: 2,
                right: 2,
                top: 1,
                height: 22,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.field),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withValues(alpha: 0.30),
                        Colors.white.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
            Text(
              label,
              style: AppText.button.copyWith(
                color: enabled ? Colors.white : AppColors.textSecondary,
                shadows: enabled
                    ? [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          offset: const Offset(0, 1),
                          blurRadius: 2,
                        )
                      ]
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-width frosted-glass button with purple label.
class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Widget? leading;

  const SecondaryButton(
      {super.key, required this.label, this.onPressed, this.leading});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onPressed,
      builder: (context, pressed) => SizedBox(
        width: double.infinity,
        height: 54,
        child: GlassBox(
          radius: AppRadius.field + 2,
          padding: EdgeInsets.zero,
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 8)],
                Text(label,
                    style: AppText.button.copyWith(color: AppColors.primary)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Centered purple text link ("Skip for now", "Back to sign in"...).
class LinkButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color? color;

  const LinkButton(
      {super.key, required this.label, this.onPressed, this.color});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(label,
          style: AppText.link.copyWith(color: color ?? AppColors.primary)),
    );
  }
}
