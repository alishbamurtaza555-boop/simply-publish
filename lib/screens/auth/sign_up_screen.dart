import 'package:flutter/material.dart';
import 'package:simply_publish/screens/auth/connect_accounts_screen.dart';
import 'package:simply_publish/screens/auth/sign_in_screen.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _name = TextEditingController(text: 'Ahmed Khan');
  final _email = TextEditingController(text: 'ahmed@example.com');
  final _password = TextEditingController(text: 'password123');

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (_name.text.trim().isEmpty ||
        !_email.text.contains('@') ||
        _password.text.length < 6) {
      showSnack(context,
          'Enter your name, a valid email and a password of 6+ characters.');
      return;
    }
    go(context, const ConnectAccountsScreen());
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Get started',
      heading: 'Create your account',
      subtitle: 'Start publishing smarter.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextField(label: 'Full name', controller: _name),
          const Gap(16),
          AppTextField(
              label: 'Email',
              controller: _email,
              keyboardType: TextInputType.emailAddress),
          const Gap(16),
          AppTextField(label: 'Password', controller: _password, obscure: true),
          const Gap(20),
          const InfoBox('By continuing, you agree to the Terms and Privacy Policy.'),
          const Gap(20),
          PrimaryButton(label: 'Create account', onPressed: _submit),
          const Gap(14),
          Center(child: Text('or continue with', style: AppText.caption)),
          const Gap(14),
          SecondaryButton(
            label: 'Continue with Google',
            leading: Text('G',
                style: AppText.title.copyWith(color: AppColors.textPrimary)),
            onPressed: _submit,
          ),
          const Gap(10),
          Center(
            child: LinkButton(
              label: 'Already registered? Sign in',
              onPressed: () => goReplace(context, const SignInScreen()),
            ),
          ),
        ],
      ),
    );
  }
}
