import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../widgets/app_field.dart';
import '../widgets/app_logo.dart';
import '../widgets/auth_footer.dart';
import '../widgets/primary_button.dart';
import 'forgot_password_screen.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  void login() {
    if (!formKey.currentState!.validate()) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppSettings.text;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: AppLogo()),
                const SizedBox(height: 32),
                Text(
                  t('Login to your account', 'سجل دخول لحسابك'),
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 24),
                AppField(
                  hint: t('Enter your email', 'اكتب الإيميل'),
                  icon: Icons.mail_outline,
                  validator: (value) => (value ?? '').contains('@')
                      ? null
                      : t('Enter a valid email', 'اكتب إيميل صحيح'),
                ),
                AppField(
                  hint: t('Enter your password', 'اكتب كلمة السر'),
                  icon: Icons.lock_outline,
                  isPassword: true,
                  validator: (value) => (value ?? '').length >= 6
                      ? null
                      : t('At least 6 characters', '٦ حروف على الأقل'),
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ForgotPasswordScreen(),
                      ),
                    ),
                    child: Text(t('Forget Password?', 'نسيت كلمة السر؟')),
                  ),
                ),
                const SizedBox(height: 16),
                PrimaryButton(label: t('Login', 'دخول'), onPressed: login),
                AuthFooter(
                  question: t("Don't have an account?", 'معندكش حساب؟'),
                  action: t('Signup', 'اعمل حساب'),
                  googleLabel: t('Login with Google', 'الدخول بجوجل'),
                  onAction: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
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