import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../widgets/app_field.dart';
import '../widgets/app_logo.dart';
import '../widgets/auth_footer.dart';
import '../widgets/primary_button.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final password = TextEditingController();

  @override
  void dispose() {
    password.dispose();
    super.dispose();
  }

  void register() {
    if (!formKey.currentState!.validate()) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
          (_) => false,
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
                  t('Create your account', 'اعمل حسابك'),
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 24),
                AppField(
                  hint: t('Enter your name', 'اكتب اسمك'),
                  icon: Icons.person_outline,
                  validator: (value) => (value ?? '').trim().isNotEmpty
                      ? null
                      : t('Enter your name', 'اكتب اسمك'),
                ),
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
                  controller: password,
                  validator: (value) => (value ?? '').length >= 6
                      ? null
                      : t('At least 6 characters', '٦ حروف على الأقل'),
                ),
                AppField(
                  hint: t('Confirm your password', 'أكد كلمة السر'),
                  icon: Icons.lock_outline,
                  isPassword: true,
                  validator: (value) => value == password.text
                      ? null
                      : t('Passwords do not match', 'كلمتين السر مش زي بعض'),
                ),
                const SizedBox(height: 16),
                PrimaryButton(label: t('Sign up', 'إنشاء حساب'), onPressed: register),
                AuthFooter(
                  question: t('Already have an account?', 'عندك حساب؟'),
                  action: t('Login', 'دخول'),
                  googleLabel: t('Sign up with Google', 'التسجيل بجوجل'),
                  onAction: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}