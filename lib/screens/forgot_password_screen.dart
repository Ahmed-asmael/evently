import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../widgets/primary_button.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppSettings.text;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          t('Forget Password', 'نسيت كلمة السر'),
          style: const TextStyle(fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.asset(
                isDark
                    ? 'assets/images/forgot_password_dark.png'
                    : 'assets/images/forgot_password.png',
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: t('Reset password', 'إعادة تعيين كلمة السر'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        t('Reset is not connected yet', 'إعادة التعيين لسه متربطتش'),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}