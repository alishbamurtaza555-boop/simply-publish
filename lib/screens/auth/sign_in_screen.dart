import 'package:flutter/material.dart';
import 'package:simply_publish/screens/auth/reset_password_screen.dart';
import 'package:simply_publish/screens/auth/sign_up_screen.dart';
import 'package:simply_publish/screens/main_shell.dart';
import 'package:simply_publish/state/app_state.dart';
import 'package:simply_publish/theme/app_theme.dart';
import 'package:simply_publish/utils/nav.dart';
import 'package:simply_publish/widgets/widgets.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController(text: 'ahmed@example.com');
  final _password = TextEditingController(text: 'password123');

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _signIn() {
    if (!_email.text.contains('@') || _password.text.isEmpty) {
      showSnack(context, 'Enter a valid email and password.');
      return;
    }
    // Returning user: all four mock accounts are already connected.
    AppState.connectAll();
    goRoot(context, const MainShell());
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      navTitle: 'Welcome back',
      heading: 'Sign in',
      subtitle: 'Access your connected accounts and projects.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(10),
          AppTextField(
              label: 'Email',
              controller: _email,
              keyboardType: TextInputType.emailAddress),
          const Gap(16),
          AppTextField(label: 'Password', controller: _password, obscure: true),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => go(context, const ResetPasswordScreen()),
              child: const Text('Forgot password?'),
            ),
          ),
          const Gap(8),
          PrimaryButton(label: 'Sign in', onPressed: _signIn),
          const Gap(16),
          Center(child: Text('or', style: AppText.caption)),
          const Gap(16),
          SecondaryButton(label: 'Continue with Google', onPressed: _signIn),
          const Gap(24),
          Center(
            child: LinkButton(
              label: 'New to Simply Publish? Create account',
              onPressed: () => goReplace(context, const SignUpScreen()),
            ),
          ),
        ],
      ),
    );
  }
}
