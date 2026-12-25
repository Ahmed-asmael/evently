import 'dart:async';
import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../widgets/app_logo.dart';
import 'setup_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ListenableBuilder(
            listenable: AppSettings.isArabic,
            builder: (_, __) => SetupScreen(
              key: ValueKey(AppSettings.isArabic.value),
            ),
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(child: Center(child: AppLogo(width: 240))),
            Image.asset('assets/images/route_logo.png', width: 70, color: color),
            const SizedBox(height: 8),
            const Text('Supervised by Mohamed Nabil'),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}