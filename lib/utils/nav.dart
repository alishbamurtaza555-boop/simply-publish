import 'package:flutter/material.dart';

import '../state/app_state.dart';

/// Silky page transition: incoming page fades, glides in and settles with a
/// tiny scale; the outgoing page drifts back and dims.
class SmoothRoute<T> extends PageRouteBuilder<T> {
  SmoothRoute(Widget page)
      : super(
          pageBuilder: (_, __, ___) => page,
          transitionDuration: const Duration(milliseconds: 560),
          reverseTransitionDuration: const Duration(milliseconds: 420),
          transitionsBuilder: (context, anim, secondary, child) {
            final curved = CurvedAnimation(
              parent: anim,
              curve: Curves.easeOutQuart,
              reverseCurve: Curves.easeInCubic,
            );
            final out = CurvedAnimation(
              parent: secondary,
              curve: Curves.easeInOutCubic,
            );
            return SlideTransition(
              position: Tween<Offset>(
                begin: Offset.zero,
                end: const Offset(-0.05, 0),
              ).animate(out),
              child: FadeTransition(
                opacity: Tween<double>(begin: 1, end: 0.6).animate(out),
                child: FadeTransition(
                  opacity: curved,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.07, 0),
                      end: Offset.zero,
                    ).animate(curved),
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.985, end: 1).animate(curved),
                      child: child,
                    ),
                  ),
                ),
              ),
            );
          },
        );
}

/// Push a screen.
Future<T?> go<T>(BuildContext context, Widget screen) =>
    Navigator.of(context).push<T>(SmoothRoute<T>(screen));

/// Replace the current screen.
void goReplace(BuildContext context, Widget screen) =>
    Navigator.of(context).pushReplacement(SmoothRoute<void>(screen));

/// Clear the stack and make [screen] the root.
void goRoot(BuildContext context, Widget screen) =>
    Navigator.of(context).pushAndRemoveUntil(
        SmoothRoute<void>(screen), (route) => false);

/// Pop back to the main shell (root) and optionally switch tab.
void backToShell(BuildContext context, {int? tab}) {
  if (tab != null) AppState.tab.value = tab;
  Navigator.of(context).popUntil((route) => route.isFirst);
}
