import 'package:flutter/material.dart';

import '../models/content_models.dart';
import '../theme/app_theme.dart';
import 'glass.dart';

/// Frosted-glass card. Optionally "selected" (purple glow) and tappable.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool selected;
  final Color? color;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.onTap,
    this.selected = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return FadeSlideIn(
      duration: const Duration(milliseconds: 640),
      dy: 14,
      child: GlassBox(
        padding: padding,
        selected: selected,
        onTap: onTap,
        tint: color == null || color == AppColors.canvas ? null : color,
        child: child,
      ),
    );
  }
}

enum InfoTone { info, success, warning }

/// Soft coloured notice box (lavender / green / amber).
class InfoBox extends StatelessWidget {
  final String text;
  final InfoTone tone;

  const InfoBox(this.text, {super.key, this.tone = InfoTone.info});

  @override
  Widget build(BuildContext context) {
    late final Color bg;
    late final Color fg;
    switch (tone) {
      case InfoTone.info:
        bg = AppColors.lavender;
        fg = AppColors.primaryDark;
        break;
      case InfoTone.success:
        bg = AppColors.successBg;
        fg = AppColors.successText;
        break;
      case InfoTone.warning:
        bg = AppColors.warningBg;
        fg = AppColors.warningText;
        break;
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [bg, bg.withValues(alpha: 0.55)],
        ),
        border: Border.all(color: fg.withValues(alpha: 0.18)),
        borderRadius: BorderRadius.circular(AppRadius.field),
        boxShadow: [
          BoxShadow(
            color: fg.withValues(alpha: 0.07),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Text(
        text,
        style: TextStyle(
          color: fg,
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          height: 1.35,
        ),
      ),
    );
  }
}

/// Row with a bold title and an optional purple action ("Edit", "Filter"...).
class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;

  const SectionHeader(this.title, {super.key, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppText.h2.copyWith(fontSize: 16)),
        if (action != null)
          GestureDetector(
            onTap: onAction,
            child: Text(action!, style: AppText.link.copyWith(fontSize: 12.5)),
          ),
      ],
    );
  }
}

/// Lavender pill used for tags / keywords.
class TagChip extends StatelessWidget {
  final String text;

  const TagChip(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.glass(0.7),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.25)),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.10),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(text,
          style: TextStyle(
              color: AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w700)),
    );
  }
}

/// Coloured status text on the right of list rows.
class StatusLabel extends StatelessWidget {
  final PublishStatus status;
  final String? overrideText;

  const StatusLabel(this.status, {super.key, this.overrideText});

  @override
  Widget build(BuildContext context) {
    Color c;
    switch (status) {
      case PublishStatus.published:
        c = AppColors.successText;
        break;
      case PublishStatus.uploading:
      case PublishStatus.scheduled:
        c = AppColors.primary;
        break;
      case PublishStatus.needsAttention:
        c = AppColors.danger;
        break;
      case PublishStatus.draft:
        c = AppColors.textSecondary;
        break;
    }
    return Text(
      overrideText ?? status.label,
      style: TextStyle(color: c, fontSize: 12, fontWeight: FontWeight.w800),
    );
  }
}

/// Small green "Approved" / "Connected" text.
class SuccessLabel extends StatelessWidget {
  final String text;

  const SuccessLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Text(text,
      style: TextStyle(
          color: AppColors.successText,
          fontSize: 12,
          fontWeight: FontWeight.w800));
}

/// Standard list row: leading + title/subtitle + trailing.
class ListRowCard extends StatelessWidget {
  final Widget leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool selected;

  const ListRowCard({
    super.key,
    required this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      selected: selected,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: [
          leading,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.title),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(subtitle!, style: AppText.caption),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}

/// Filled purple circle with check (selected) or empty ring (unselected).
class CheckCircle extends StatelessWidget {
  final bool checked;
  final double size;

  const CheckCircle({super.key, required this.checked, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: checked
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF8BADC5), Color(0xFF476C8A)],
              )
            : null,
        color: checked ? null : AppColors.glass(0.6),
        border: Border.all(
            color: checked ? Colors.white.withValues(alpha: 0.6) : AppColors.border,
            width: 1.5),
        boxShadow: checked
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.45),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: checked
          ? Icon(Icons.check_rounded, color: Colors.white, size: size * 0.68)
          : null,
    );
  }
}

/// Selectable row (radio / checkbox style) used in platform & option pickers.
class SelectableTile extends StatelessWidget {
  final Widget leading;
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  const SelectableTile({
    super.key,
    required this.leading,
    required this.title,
    this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListRowCard(
      leading: leading,
      title: title,
      subtitle: subtitle,
      selected: selected,
      onTap: onTap,
      trailing: CheckCircle(checked: selected),
    );
  }
}

/// Lavender progress card ("Analyzing video 64%").
class ProgressCard extends StatelessWidget {
  final String label;
  final double value; // 0..1
  final String? trailing;
  final Widget? leading;

  const ProgressCard({
    super.key,
    required this.label,
    required this.value,
    this.trailing,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      radius: AppRadius.tile,
      tint: AppColors.lavenderDeep,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (leading != null) Center(child: leading!),
          if (leading != null) const SizedBox(height: 10),
          Row(
            mainAxisAlignment: leading != null
                ? MainAxisAlignment.center
                : MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: AppText.h2.copyWith(
                      fontSize: 16,
                      color: leading != null
                          ? AppColors.textPrimary
                          : AppColors.primary)),
              if (trailing != null)
                Text(trailing!,
                    style: AppText.h2
                        .copyWith(fontSize: 14, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 12),
          GlowBar(value: value),
        ],
      ),
    );
  }
}

/// KPI tile for the 2x2 analytics grid.
class KpiCard extends StatelessWidget {
  final String label;
  final String value;

  const KpiCard({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.caption),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: ShaderMask(
              shaderCallback: (r) => LinearGradient(
                colors: AppColors.headGradient,
              ).createShader(r),
              child: Text(value, style: AppText.kpi.copyWith(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
