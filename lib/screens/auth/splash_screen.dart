import 'dart:async';

import 'package:flutter/material.dart';
import 'package:simply_publish/screens/auth/welcome_screen.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2400), () {
      if (mounted) goReplace(context, const WelcomeScreen());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: AuroraBackground(
        child: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 5),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.4, end: 1),
              duration: const Duration(milliseconds: 1100),
              curve: Curves.elasticOut,
              builder: (_, v, child) => Transform.scale(scale: v, child: child),
              child: const BrandMark(size: 104),
            ),
            const Gap(24),
            Text('Simply Publish',
                style: AppText.h1.copyWith(fontSize: 32)),
            const Gap(8),
            Text('Upload once. Publish smarter.', style: AppText.subtitle),
            const Spacer(flex: 5),
            SizedBox(
              width: 110,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(milliseconds: 2200),
                builder: (_, value, __) => GlowBar(value: value, height: 6),
              ),
            ),
            const Gap(48),
          ],
        ),
        ),
      ),
    );
  }
}
