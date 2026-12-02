import 'package:flutter/material.dart';
import 'package:simply_publish/widgets/widgets.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _email = TextEditingController(text: 'ahmed@example.com');
  bool _sent = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _send() {
    if (!_email.text.contains('@')) {
      showSnack(context, 'Enter a valid email address.');
      return;
    }
    setState(() => _sent = true);
    showSnack(context, 'Reset link sent to ${_email.text.trim()}');
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Account access',
      heading: 'Reset password',
      subtitle: 'We will send a reset link to your email.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(8),
          const Center(child: IconBadge(icon: Icons.mail_outline_rounded, size: 84)),
          const Gap(32),
          AppTextField(
              label: 'Email address',
              controller: _email,
              keyboardType: TextInputType.emailAddress),
          const Gap(20),
          PrimaryButton(
              label: _sent ? 'Resend reset link' : 'Send reset link',
              onPressed: _send),
          const Gap(20),
          const InfoBox('Check your email, then follow the secure link.'),
          const Gap(24),
          Center(
            child: LinkButton(
              label: 'Back to sign in',
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
