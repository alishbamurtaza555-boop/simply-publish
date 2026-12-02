import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/auth/sign_in_screen.dart';
import 'package:simply_publish/screens/auth/sign_up_screen.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: AuroraBackground(
        child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(16),
              const BrandHeader(),
              const Gap(28),
              const _HeroCard(),
              const Gap(28),
              ShaderMask(
                shaderCallback: (r) => LinearGradient(
                  colors: AppColors.headGradient,
                ).createShader(r),
                child: Text('One video. Every platform.',
                    style: AppText.h1
                        .copyWith(fontSize: 34, color: Colors.white)),
              ),
              const Gap(12),
              Text(
                'AI prepares your thumbnails, captions and clips.\nYou decide when to publish.',
                style: AppText.subtitle.copyWith(fontSize: 15, height: 1.4),
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Get started',
                onPressed: () => go(context, const SignUpScreen()),
              ),
              const Gap(10),
              SecondaryButton(
                label: 'I already have an account',
                onPressed: () => go(context, const SignInScreen()),
              ),
              const Gap(16),
            ],
          ),
        ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 230,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.glass(0.75),
            AppColors.lavenderDeep.withValues(alpha: 0.55),
          ],
        ),
        border: Border.all(color: AppColors.rim(0.9), width: 1.3),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.20),
            blurRadius: 34,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 16,
            top: 36,
            right: 84,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.canvas,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.10),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ThumbPlaceholder(
                      variant: ThumbVariant.host,
                      aspectRatio: 16 / 8.5,
                      radius: 8),
                  const Gap(8),
                  Container(
                      height: 6,
                      width: 90,
                      decoration: BoxDecoration(
                          color: AppColors.lavenderDeep,
                          borderRadius: BorderRadius.circular(4))),
                  const Gap(5),
                  Container(
                      height: 6,
                      width: 60,
                      decoration: BoxDecoration(
                          color: AppColors.lavenderDeep,
                          borderRadius: BorderRadius.circular(4))),
                  const Gap(4),
                ],
              ),
            ),
          ),
          Positioned(
            right: 16,
            top: 16,
            child: Floating(
              amplitude: 7,
              child: Container(
              width: 100,
              padding: const EdgeInsets.all(8),
              decoration: raisedPurple(16),
              child: Column(
                children: [
                  const ThumbPlaceholder(
                    variant: ThumbVariant.gaming,
                    width: 84,
                    height: 96,
                    radius: 10,
                  ),
                  const Gap(6),
                  const Text('Short clip',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 14,
            child: Row(
              children: [
                for (final p in SocialPlatform.values) ...[
                  PlatformLogo(platform: p, size: 32),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          Positioned(
            right: 24,
            bottom: 12,
            child: Floating(
              amplitude: 5,
              phase: 0.5,
              child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 22,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Icon(Icons.auto_awesome_outlined,
                  color: AppColors.primary, size: 28),
            ),
            ),
          ),
        ],
      ),
    );
  }
}
