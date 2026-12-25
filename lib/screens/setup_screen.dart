import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../widgets/app_logo.dart';
import '../widgets/primary_button.dart';
import 'onboarding_screen.dart';

class SetupScreen extends StatelessWidget {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final t = AppSettings.text;
    final isArabic = AppSettings.isArabic.value;
    final isDark = AppSettings.themeMode.value == ThemeMode.dark;
    final labelStyle = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: colors.primary,
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(child: AppLogo()),
              const SizedBox(height: 16),
              Expanded(
                child: Center(
                  child: Image.asset('assets/images/onboarding_personalize.png'),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                t('Personalize Your Experience', 'خصص تجربتك'),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                t(
                  'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.',
                  'اختار الثيم واللغة اللي تفضلهم عشان تبدأ بتجربة مريحة ومناسبة لأسلوبك.',
                ),
                style: TextStyle(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(t('Language', 'اللغة'), style: labelStyle),
                  const Spacer(),
                  OptionBox(
                    selected: !isArabic,
                    onTap: () => AppSettings.isArabic.value = false,
                    child: const Text('English'),
                  ),
                  const SizedBox(width: 8),
                  OptionBox(
                    selected: isArabic,
                    onTap: () => AppSettings.isArabic.value = true,
                    child: const Text('Arabic'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(t('Theme', 'الثيم'), style: labelStyle),
                  const Spacer(),
                  OptionBox(
                    selected: !isDark,
                    onTap: () => AppSettings.themeMode.value = ThemeMode.light,
                    child: const Icon(Icons.light_mode_outlined),
                  ),
                  const SizedBox(width: 8),
                  OptionBox(
                    selected: isDark,
                    onTap: () => AppSettings.themeMode.value = ThemeMode.dark,
                    child: const Icon(Icons.dark_mode_outlined),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: t("Let's start", 'يلا نبدأ'),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OptionBox extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  const OptionBox({
    super.key,
    required this.selected,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = selected ? Colors.white : colors.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? colors.primary : colors.surface,
          border: Border.all(color: colors.outline),
          borderRadius: BorderRadius.circular(8),
        ),
        child: IconTheme(
          data: IconThemeData(color: foreground, size: 20),
          child: DefaultTextStyle.merge(
            style: TextStyle(color: foreground),
            child: child,
          ),
        ),
      ),
    );
  }
}