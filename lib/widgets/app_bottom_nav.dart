import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'glass.dart';

/// Bottom navigation: Home, Content, Create (center purple +), Planner, Profile.
/// Indices: 0 Home · 1 Content · 2 Create · 3 Planner · 4 Profile.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = <_NavItem>[
    _NavItem('Home', Icons.home_outlined, Icons.home_rounded),
    _NavItem('Content', Icons.folder_open_outlined, Icons.folder_rounded),
    _NavItem('Create', Icons.add_rounded, Icons.add_rounded),
    _NavItem('Planner', Icons.calendar_month_outlined,
        Icons.calendar_month_rounded),
    _NavItem('Profile', Icons.person_outline_rounded, Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 6, 14, 10),
        child: GlassBox(
          radius: 30,
          blur: 22,
          padding: EdgeInsets.zero,
          child: SizedBox(
            height: 68,
            child: Row(
              children: [
                for (var i = 0; i < _items.length; i++)
                  Expanded(
                    child: i == 2
                        ? _CreateButton(onTap: () => onTap(i))
                        : _NavButton(
                            item: _items[i],
                            selected: currentIndex == i,
                            onTap: () => onTap(i),
                          ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;

  const _NavItem(this.label, this.icon, this.activeIcon);
}

class _NavButton extends StatelessWidget {
  final _NavItem item;
  final bool selected;
  final VoidCallback onTap;

  const _NavButton(
      {required this.item, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textSecondary;
    return InkResponse(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.12)
                  : Colors.transparent,
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.25),
                        blurRadius: 12,
                      )
                    ]
                  : null,
            ),
            child: Icon(selected ? item.activeIcon : item.icon,
                color: color, size: 23),
          ),
          const SizedBox(height: 1),
          Text(
            item.label,
            style: TextStyle(
              color: color,
              fontSize: 10.5,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CreateButton extends StatelessWidget {
  final VoidCallback onTap;

  const _CreateButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PressScale(
          onTap: onTap,
          builder: (context, pressed) => Container(
            width: 52,
            height: 40,
            decoration: raisedPurple(14, pressed: pressed),
            child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
          ),
        ),
        const SizedBox(height: 3),
        Text('Create',
            style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 10.5,
                fontWeight: FontWeight.w600)),
      ],
    );
  }
}
