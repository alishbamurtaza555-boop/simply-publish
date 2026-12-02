import 'package:flutter/material.dart';
import 'package:simply_publish/screens/create/upload_screen.dart';
import 'package:simply_publish/screens/home/home_screen.dart';
import 'package:simply_publish/screens/library/content_screen.dart';
import 'package:simply_publish/screens/planner/planner_screen.dart';
import 'package:simply_publish/screens/profile/profile_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

/// Home · Content · Create(+) · Planner · Profile.
/// Must stay the root route (flows use popUntil(isFirst) to return here).
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: AppState.tab,
      builder: (context, index, _) {
        return Scaffold(
          backgroundColor: AppColors.bg,
          body: AuroraBackground(
            child: TabFade(
            index: index,
            children: const [
              HomeScreen(),
              ContentScreen(),
              SizedBox.shrink(), // Create is a pushed flow, not a tab
              PlannerScreen(),
              ProfileScreen(),
            ],
            ),
          ),
          bottomNavigationBar: AppBottomNav(
            currentIndex: index,
            onTap: (i) {
              if (i == 2) {
                AppState.resetFlow();
                go(context, const UploadScreen());
              } else {
                AppState.tab.value = i;
              }
            },
          ),
        );
      },
    );
  }
}
