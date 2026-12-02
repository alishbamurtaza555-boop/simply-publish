import 'package:flutter/material.dart';
import 'package:simply_publish/models/mock_data.dart';
import 'package:simply_publish/screens/auth/connected_accounts_screen.dart';
import 'package:simply_publish/screens/auth/welcome_screen.dart';
import 'package:simply_publish/screens/profile/notifications_screen.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget _chevron() =>
      Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary);

  Future<void> _logout(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log out?'),
        content: const Text('You can sign back in any time.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Log out',
                  style: TextStyle(color: AppColors.danger))),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      AppState.signOut();
      goRoot(context, const WelcomeScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return TabPage(
      navTitle: 'Profile',
      heading: 'Your profile',
      subtitle: 'Manage your account and preferences.',
      onBack: () => AppState.tab.value = 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const UserAvatar(size: 68),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(MockData.user.name,
                      style: AppText.h2.copyWith(fontSize: 21)),
                  const SizedBox(height: 2),
                  Text(MockData.user.email, style: AppText.subtitle),
                ],
              ),
            ],
          ),
          const Gap(24),
          Text('Account', style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(12),
          ...spaced([
            ListRowCard(
              leading: const IconBadge(icon: Icons.link_rounded),
              title: 'Connected accounts',
              subtitle: 'Manage publishing permissions',
              trailing: _chevron(),
              onTap: () => go(context, const ConnectedAccountsScreen()),
            ),
            ListRowCard(
              leading: const IconBadge(icon: Icons.text_fields_rounded),
              title: 'Content preferences',
              subtitle: 'Language and caption style',
              trailing: _chevron(),
              onTap: () => showInfoSheet(context,
                  title: 'Content preferences',
                  body:
                      'Caption language: English\nCaption style: Short and friendly\nAutomatic captions: On'),
            ),
            ListRowCard(
              leading: const IconBadge(icon: Icons.notifications_none_rounded),
              title: 'Notifications',
              subtitle: 'Processing and publishing updates',
              trailing: _chevron(),
              onTap: () => go(context, const NotificationsScreen()),
            ),
            ValueListenableBuilder<bool>(
              valueListenable: AppTheme.dark,
              builder: (_, d, __) => ListRowCard(
                leading: IconBadge(
                    icon: d ? Icons.dark_mode_rounded : Icons.light_mode_rounded),
                title: 'Dark mode',
                subtitle: d ? 'On' : 'Off',
                trailing: Switch(
                  value: d,
                  onChanged: (_) => AppTheme.toggle(),
                ),
                onTap: AppTheme.toggle,
              ),
            ),
          ]),
          const Gap(24),
          Text('Privacy & support', style: AppText.h2.copyWith(fontSize: 16)),
          const Gap(12),
          ...spaced([
            ListRowCard(
              leading: const IconBadge(icon: Icons.shield_outlined),
              title: 'Security & privacy',
              subtitle: 'Password and account data',
              trailing: _chevron(),
              onTap: () => showInfoSheet(context,
                  title: 'Security & privacy',
                  body:
                      'We never store your social media passwords. Publishing access is granted through each platform\'s official authorization and can be removed at any time.'),
            ),
            ListRowCard(
              leading: const IconBadge(icon: Icons.chat_bubble_outline_rounded),
              title: 'Help & support',
              subtitle: 'FAQs and contact',
              trailing: _chevron(),
              onTap: () => showInfoSheet(context,
                  title: 'Help & support',
                  body: 'Questions? Email support@simplypublish.app and we will get back to you.'),
            ),
          ]),
          const Gap(14),
          GestureDetector(
            onTap: () => _logout(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text('Log out',
                  style: AppText.link.copyWith(color: AppColors.danger)),
            ),
          ),
        ],
      ),
    );
  }
}
