import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Strict design tokens for Simply Publish.
class AppColors {
  AppColors._();

  static bool get _d => AppTheme.dark.value;

  // Brand / accent, matched to the supplied Simply Publish UI reference.
  static Color get primary =>
      _d ? const Color(0xFFA78BFA) : const Color(0xFF6D28D9);
  static Color get primaryDark =>
      _d ? const Color(0xFFC4B5FD) : const Color(0xFF5B21B6);
  static Color get lavender =>
      _d ? const Color(0xFF211A3F) : const Color(0xFFF5F3FF);
  static Color get lavenderDeep =>
      _d ? const Color(0xFF30265A) : const Color(0xFFEDE9FE);

  // Surfaces
  static Color get bg =>
      _d ? const Color(0xFF0F0B1E) : const Color(0xFFFAF9FD);
  static Color get canvas => _d ? const Color(0xFF171128) : Colors.white;
  static Color get card =>
      _d ? const Color(0xFF1E1736) : Colors.white;
  static Color get border =>
      _d ? const Color(0xFF362C5C) : const Color(0xFFE2E8F0);
  static Color get glassBase => _d ? const Color(0xFF2A2050) : Colors.white;

  /// Glass fill colour at a given alpha (white in light, purple in dark).
  static Color glass(double a) => glassBase.withValues(alpha: a);

  /// Bright rim light: white in light mode, faint white in dark.
  static Color rim(double a) =>
      Colors.white.withValues(alpha: _d ? a * 0.16 : a);

  // Text
  static Color get textPrimary =>
      _d ? const Color(0xFFF4F0FF) : const Color(0xFF17152B);
  static Color get textSecondary =>
      _d ? const Color(0xFFB4A8D8) : const Color(0xFF64748B);

  // Status
  static const Color success = Color(0xFF16A34A);
  static Color get successText =>
      _d ? const Color(0xFF34D399) : const Color(0xFF047857);
  static Color get successBg =>
      _d ? const Color(0xFF0F2E27) : const Color(0xFFECFDF5);
  static Color get danger =>
      _d ? const Color(0xFFF87171) : const Color(0xFFDC2626);
  static Color get warningText =>
      _d ? const Color(0xFFFBBF24) : const Color(0xFFB45309);
  static Color get warningBg =>
      _d ? const Color(0xFF2E2410) : const Color(0xFFFFFBEB);

  static const Color ink = Color(0xFF1B1530); // dark overlay labels

  /// Heading / big-number gradient.
  static List<Color> get headGradient => _d
      ? const [Color(0xFFFFFFFF), Color(0xFFC4B5FD)]
      : const [Color(0xFF1B1530), Color(0xFF5B21B6)];
}

class AppRadius {
  AppRadius._();

  static const double field = 12;
  static const double card = 14;
  static const double tile = 16;
  static const double pill = 999;
}

class AppSpacing {
  AppSpacing._();

  static const double screen = 20; // horizontal screen padding
  static const double gap = 12;
}

/// Reusable text styles (Lato, matching the mockups).
class AppText {
  AppText._();

  static TextStyle _lato(double size, FontWeight weight, Color color,
          {double? height, double? letterSpacing}) =>
      GoogleFonts.lato(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  static TextStyle get h1 =>
      _lato(28, FontWeight.w800, AppColors.textPrimary, height: 1.15);
  static TextStyle get h2 =>
      _lato(18, FontWeight.w800, AppColors.textPrimary);
  static TextStyle get title =>
      _lato(15, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get body =>
      _lato(14, FontWeight.w500, AppColors.textPrimary, height: 1.35);
  static TextStyle get subtitle =>
      _lato(13, FontWeight.w500, AppColors.textSecondary);
  static TextStyle get caption =>
      _lato(12, FontWeight.w500, AppColors.textSecondary);
  static TextStyle get label =>
      _lato(12, FontWeight.w700, AppColors.textSecondary);
  static TextStyle get link =>
      _lato(13, FontWeight.w700, AppColors.primary);
  static TextStyle get kpi =>
      _lato(26, FontWeight.w800, AppColors.textPrimary);
  static TextStyle get button =>
      _lato(15, FontWeight.w700, Colors.white);
}

class AppTheme {
  AppTheme._();

  /// true = dark mode. Starts in the light appearance shown in the reference.
  static final ValueNotifier<bool> dark = ValueNotifier<bool>(false);

  /// Flip the theme and repaint every widget (colours are read live).
  static void toggle() {
    dark.value = !dark.value;
    void visit(Element e) {
      e.markNeedsBuild();
      e.visitChildren(visit);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(visit);
  }

  static ThemeData current() => dark.value ? darkTheme() : light();

  static ThemeData light() => _build(Brightness.light);
  static ThemeData darkTheme() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
    ).copyWith(
      primary: AppColors.primary,
      onPrimary: Colors.white,
      surface: AppColors.canvas,
      onSurface: AppColors.textPrimary,
      error: AppColors.danger,
      outline: AppColors.border,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.bg,
      splashFactory: InkRipple.splashFactory,
    );

    OutlineInputBorder border(Color c) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: BorderSide(color: c, width: 1),
        );

    return base.copyWith(
      textTheme: GoogleFonts.latoTextTheme(base.textTheme).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      dividerTheme: DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.canvas,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: AppText.subtitle.copyWith(fontSize: 14),
        border: border(AppColors.border),
        enabledBorder: border(AppColors.border),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: BorderSide(color: AppColors.primary, width: 1.6),
        ),
        errorBorder: border(AppColors.danger),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.lavenderDeep,
          disabledForegroundColor: AppColors.textSecondary,
          elevation: 0,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.field)),
          textStyle: AppText.button,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          backgroundColor: AppColors.canvas,
          minimumSize: const Size.fromHeight(52),
          side: BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.field)),
          textStyle: AppText.button.copyWith(color: AppColors.primary),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: AppText.link,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.canvas,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.tile)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.field)),
      ),
    );
  }
}
