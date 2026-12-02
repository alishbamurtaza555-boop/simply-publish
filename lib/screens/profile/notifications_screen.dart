import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/widgets/widgets.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _allRead = false;

  IconData _icon(NotificationKind k) {
    switch (k) {
      case NotificationKind.ai:
        return Icons.auto_awesome_outlined;
      case NotificationKind.published:
        return Icons.check_rounded;
      case NotificationKind.reconnect:
      case NotificationKind.connected:
        return Icons.link_rounded;
      case NotificationKind.schedule:
        return Icons.calendar_today_outlined;
    }
  }

  Widget _row(AppNotification n) {
    return ListRowCard(
      leading: IconBadge(icon: _icon(n.kind)),
      title: n.title,
      subtitle: n.subtitle,
      trailing: (n.today && !_allRead)
          ? Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                  color: AppColors.primary, shape: BoxShape.circle),
            )
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final today = MockData.notifications.where((n) => n.today).toList();
    final earlier = MockData.notifications.where((n) => !n.today).toList();

    return FlowScaffold(
      navTitle: 'Account',
      heading: 'Notifications',
      subtitle: 'Updates about your content and accounts.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader('Today',
              action: 'Mark all read',
              onAction: () => setState(() => _allRead = true)),
          const Gap(12),
          ...spaced([for (final n in today) _row(n)]),
          const Gap(24),
          const SectionHeader('Earlier'),
          const Gap(12),
          ...spaced([for (final n in earlier) _row(n)]),
        ],
      ),
    );
  }
}
