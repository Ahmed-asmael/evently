import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import 'login_screen.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final t = AppSettings.text;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CircleAvatar(
          radius: 48,
          backgroundColor: const Color(0xFF0E3A99),
          child: Image.asset(
            'assets/images/route_logo.png',
            width: 60,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        const Text('John Safwat', textAlign: TextAlign.center),
        const Text('johnsafwat.route@gmail.com', textAlign: TextAlign.center),
        const SizedBox(height: 24),
        SwitchListTile(
          title: Text(t('Dark mode', 'الوضع الليلي')),
          value: AppSettings.themeMode.value == ThemeMode.dark,
          onChanged: (value) => AppSettings.themeMode.value =
          value ? ThemeMode.dark : ThemeMode.light,
        ),
        ListTile(
          title: Text(t('Language', 'اللغة')),
          trailing: Text(t('English', 'العربية')),
          onTap: () =>
          AppSettings.isArabic.value = !AppSettings.isArabic.value,
        ),
        ListTile(
          title: Text(t('Logout', 'خروج')),
          trailing: Icon(Icons.logout, color: colors.error),
          onTap: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
                (_) => false,
          ),
        ),
      ],
    );
  }
}