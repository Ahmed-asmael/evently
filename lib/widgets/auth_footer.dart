import 'package:flutter/material.dart';
import '../core/app_settings.dart';

class AuthFooter extends StatelessWidget {
  final String question;
  final String action;
  final String googleLabel;
  final VoidCallback onAction;

  const AuthFooter({
    super.key,
    required this.question,
    required this.action,
    required this.googleLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        const SizedBox(height: 24),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(question),
            TextButton(
              onPressed: onAction,
              child: Text(
                action,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(child: Divider(color: colors.outline)),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                AppSettings.text('Or', 'أو'),
                style: TextStyle(color: colors.primary),
              ),
            ),
            Expanded(child: Divider(color: colors.outline)),
          ],
        ),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    AppSettings.text(
                      'Google login is not connected yet',
                      'الدخول بجوجل لسه متربطش',
                    ),
                  ),
                ),
              );
            },
            icon: Image.asset('assets/images/google_logo.png', width: 24),
            label: Text(googleLabel),
            style: OutlinedButton.styleFrom(
              backgroundColor: colors.surface,
              side: BorderSide(color: colors.outline),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}