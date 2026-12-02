import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'screens/auth/splash_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const SimplyPublishApp());

/// Bouncy, drag-anywhere scrolling so lists feel fluid on web and desktop too.
class _SmoothScroll extends MaterialScrollBehavior {
  const _SmoothScroll();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
}

class SimplyPublishApp extends StatelessWidget {
  const SimplyPublishApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppTheme.dark,
      builder: (context, isDark, _) => MaterialApp(
        title: 'Simply Publish',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.current(),
        themeAnimationDuration: const Duration(milliseconds: 450),
        scrollBehavior: const _SmoothScroll(),
        home: const SplashScreen(),
      ),
    );
  }
}
