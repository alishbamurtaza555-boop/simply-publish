import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Soft "aurora" backdrop: pale lavender gradient with blurred colour orbs.
/// Gives the frosted-glass cards something colourful to blur.
class AuroraBackground extends StatelessWidget {
  final Widget child;

  const AuroraBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
            child: CustomPaint(painter: _AuroraPainter(AppTheme.dark.value))),
        child,
      ],
    );
  }
}

class _AuroraPainter extends CustomPainter {
  final bool dark;
  const _AuroraPainter(this.dark);

  void _orb(Canvas canvas, Offset c, double r, Color color) {
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [color, color.withValues(alpha: 0)],
        ).createShader(rect),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: dark
              ? const [Color(0xFF08111E), Color(0xFF0E1D30), Color(0xFF0A1626)]
              : const [Color(0xFFF3F7FB), Color(0xFFDCE8F1), Color(0xFFEAF1F7)],
        ).createShader(rect),
    );
    final w = size.width;
    final h = size.height;
    if (dark) {
      _orb(canvas, Offset(w * 0.95, h * 0.02), w * 0.85,
          const Color(0xFF476C8A).withValues(alpha: 0.50));
      _orb(canvas, Offset(-w * 0.1, h * 0.38), w * 0.75,
          const Color(0xFF2F5573).withValues(alpha: 0.55));
      _orb(canvas, Offset(w * 1.0, h * 0.72), w * 0.8,
          const Color(0xFF1E3A51).withValues(alpha: 0.80));
      _orb(canvas, Offset(w * 0.1, h * 1.0), w * 0.7,
          const Color(0xFF6E94B2).withValues(alpha: 0.28));
    } else {
      _orb(canvas, Offset(w * 0.95, h * 0.02), w * 0.85,
          const Color(0xFF8BADC5).withValues(alpha: 0.45));
      _orb(canvas, Offset(-w * 0.1, h * 0.38), w * 0.75,
          const Color(0xFFB8C7D9).withValues(alpha: 0.32));
      _orb(canvas, Offset(w * 1.0, h * 0.72), w * 0.8,
          const Color(0xFF8BADC5).withValues(alpha: 0.38));
      _orb(canvas, Offset(w * 0.1, h * 1.0), w * 0.7,
          const Color(0xFFA9C5DA).withValues(alpha: 0.40));
    }
  }

  @override
  bool shouldRepaint(covariant _AuroraPainter old) => old.dark != dark;
}

/// Frosted-glass surface: blurred backdrop, translucent white gradient,
/// bright rim light and a soft layered shadow (glass + skeuomorphic depth).
class GlassBox extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double blur;
  final Color? tint;
  final bool selected;
  final VoidCallback? onTap;
  final bool shadow;

  const GlassBox({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.radius = AppRadius.card,
    this.blur = 14,
    this.tint,
    this.selected = false,
    this.onTap,
    this.shadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius);
    final dark = AppTheme.dark.value;
    final base =
        tint ?? (selected ? AppColors.lavenderDeep : AppColors.glassBase);
    final hi = dark ? (selected ? 0.78 : 0.58) : (selected ? 0.85 : 0.78);
    final lo = dark ? (selected ? 0.52 : 0.30) : (selected ? 0.55 : 0.46);
    final glass = ClipRRect(
      borderRadius: r,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Material(
          color: Colors.transparent,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: r,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  base.withValues(alpha: hi),
                  base.withValues(alpha: lo),
                ],
              ),
              border: Border.all(
                color: selected
                    ? AppColors.primary.withValues(alpha: 0.55)
                    : AppColors.rim(0.85),
                width: selected ? 1.4 : 1.2,
              ),
            ),
            child: InkWell(
              borderRadius: r,
              onTap: onTap,
              child: Padding(padding: padding, child: child),
            ),
          ),
        ),
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: r,
        boxShadow: shadow
            ? [
                BoxShadow(
                  color: (selected
                          ? AppColors.primary
                          : (dark ? Colors.black : const Color(0xFF1E3A51)))
                      .withValues(
                          alpha: selected
                              ? (dark ? 0.35 : 0.22)
                              : (dark ? 0.40 : 0.10)),
                  blurRadius: selected ? 26 : 22,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ]
            : null,
      ),
      child: glass,
    );
  }
}

/// Fade + rise-in on first build.
class FadeSlideIn extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final Duration delay;
  final double dy;

  const FadeSlideIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 760),
    this.delay = Duration.zero,
    this.dy = 22,
  });

  @override
  Widget build(BuildContext context) {
    final total = duration + delay;
    final startAt = total.inMilliseconds == 0
        ? 0.0
        : delay.inMilliseconds / total.inMilliseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: total,
      curve: Interval(startAt, 1, curve: Curves.easeOutQuart),
      child: child,
      builder: (_, t, child) => Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform.translate(offset: Offset(0, (1 - t) * dy), child: child),
      ),
    );
  }
}

/// Tactile press: scales down slightly while pressed.
class PressScale extends StatefulWidget {
  final Widget Function(BuildContext context, bool pressed) builder;
  final VoidCallback? onTap;

  const PressScale({super.key, required this.builder, this.onTap});

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _down = false;

  void _set(bool v) {
    if (widget.onTap == null) return;
    if (_down != v) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _set(true),
      onTapUp: (_) => _set(false),
      onTapCancel: () => _set(false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? 0.965 : 1,
        duration: Duration(milliseconds: _down ? 120 : 320),
        curve: _down ? Curves.easeOut : Curves.easeOutBack,
        child: widget.builder(context, _down),
      ),
    );
  }
}

/// Glowing gradient progress bar.
class GlowBar extends StatelessWidget {
  final double value; // 0..1
  final double height;

  const GlowBar({super.key, required this.value, this.height = 8});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth * value.clamp(0.0, 1.0);
      return Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(height),
        ),
        alignment: Alignment.centerLeft,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeOutCubic,
          width: w,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(height),
            gradient: const LinearGradient(
              colors: [Color(0xFF8BADC5), Color(0xFF476C8A)],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.5),
                blurRadius: 10,
              ),
            ],
          ),
        ),
      );
    });
  }
}

/// Raised 3D purple gradient used for primary actions and brand marks.
BoxDecoration raisedPurple(double radius, {bool pressed = false}) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    gradient: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF7399B6), Color(0xFF476C8A), Color(0xFF2A4D69)],
      stops: [0, 0.55, 1],
    ),
    border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 1),
    boxShadow: [
      BoxShadow(
        color: const Color(0xFF1E3A51),
        offset: Offset(0, pressed ? 1 : 4),
        blurRadius: 0,
      ),
      BoxShadow(
        color: AppColors.primary.withValues(alpha: 0.45),
        offset: Offset(0, pressed ? 4 : 12),
        blurRadius: pressed ? 10 : 22,
      ),
    ],
  );
}

/// Gentle endless up-and-down float (for hero elements).
class Floating extends StatefulWidget {
  final Widget child;
  final double amplitude;
  final double phase; // 0..1 offset into the cycle

  const Floating(
      {super.key, required this.child, this.amplitude = 6, this.phase = 0});

  @override
  State<Floating> createState() => _FloatingState();
}

class _FloatingState extends State<Floating>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3400),
    value: widget.phase,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(parent: _c, curve: Curves.easeInOutSine);
    return AnimatedBuilder(
      animation: curve,
      child: widget.child,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, (curve.value - 0.5) * 2 * widget.amplitude),
        child: child,
      ),
    );
  }
}

/// Cross-fades and lifts the active tab while keeping every tab's state alive.
class TabFade extends StatefulWidget {
  final int index;
  final List<Widget> children;

  const TabFade({super.key, required this.index, required this.children});

  @override
  State<TabFade> createState() => _TabFadeState();
}

class _TabFadeState extends State<TabFade>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
    value: 1,
  );

  @override
  void didUpdateWidget(covariant TabFade old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index) _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(parent: _c, curve: Curves.easeOutQuart);
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.02), end: Offset.zero)
            .animate(curve),
        child: IndexedStack(index: widget.index, children: widget.children),
      ),
    );
  }
}
