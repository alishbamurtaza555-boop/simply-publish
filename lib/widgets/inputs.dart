import 'package:flutter/material.dart';

import '../models/social_platform.dart';
import '../theme/app_theme.dart';

/// Labelled text field (label above, white field with light border).
class AppTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final bool obscure;
  final int maxLines;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.obscure = false,
    this.maxLines = 1,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: AppText.label.copyWith(color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.field),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.08),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            obscureText: obscure,
            maxLines: obscure ? 1 : maxLines,
            keyboardType: keyboardType,
            onChanged: onChanged,
            style: AppText.body,
            decoration: InputDecoration(hintText: hint),
          ),
        ),
      ],
    );
  }
}

/// Search field with the soft grey fill used on the Content screen.
class SearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onChanged;

  const SearchField({super.key, required this.hint, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      style: AppText.body,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: AppColors.glass(0.7),
        prefixIcon: Icon(Icons.search_rounded,
            color: AppColors.textSecondary, size: 20),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

/// Row of 4 equal platform filter pills (YouTube / Instagram / Facebook / TikTok).
class PlatformPills extends StatelessWidget {
  final SocialPlatform selected;
  final ValueChanged<SocialPlatform> onChanged;

  const PlatformPills(
      {super.key, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final p in SocialPlatform.values)
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                  right: p == SocialPlatform.values.last ? 0 : 8),
              child: GestureDetector(
                onTap: () => onChanged(p),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: p == selected
                        ? const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0xFF7399B6), Color(0xFF2F5573)],
                          )
                        : null,
                    color: p == selected
                        ? null
                        : AppColors.glass(0.65),
                    border: Border.all(
                        color: p == selected
                            ? Colors.white.withValues(alpha: 0.4)
                            : AppColors.rim(0.9)),
                    borderRadius: BorderRadius.circular(AppRadius.field),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(
                            alpha: p == selected ? 0.38 : 0.07),
                        blurRadius: p == selected ? 14 : 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    p.label,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: p == selected
                          ? Colors.white
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Small rounded filter chip (All / Drafts / Scheduled / Published).
class FilterChipPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const FilterChipPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF7399B6), Color(0xFF2F5573)],
                )
              : null,
          color: selected ? null : AppColors.glass(0.7),
          border: Border.all(
              color: selected
                  ? Colors.white.withValues(alpha: 0.4)
                  : AppColors.primary.withValues(alpha: 0.15)),
          borderRadius: BorderRadius.circular(AppRadius.pill),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary
                  .withValues(alpha: selected ? 0.35 : 0.06),
              blurRadius: selected ? 12 : 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : AppColors.primary,
          ),
        ),
      ),
    );
  }
}
