import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/app_settings.dart';
import 'core/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const EventlyApp());
}

class EventlyApp extends StatelessWidget {
  const EventlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([AppSettings.themeMode, AppSettings.isArabic]),
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Evently',
          theme: AppTheme.build(Brightness.light),
          darkTheme: AppTheme.build(Brightness.dark),
          themeMode: AppSettings.themeMode.value,
          builder: (context, child) {
            final isDark = Theme.of(context).brightness == Brightness.dark;
            return AnnotatedRegion<SystemUiOverlayStyle>(
              value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
              child: Directionality(
                textDirection: AppSettings.isArabic.value
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: child!,
              ),
            );
          },
          home: const SplashScreen(),
        );
      },
    );
  }
}