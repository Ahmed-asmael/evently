import 'package:flutter/material.dart';

class AppSettings {
  static final themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);
  static final isArabic = ValueNotifier<bool>(false);

  static String text(String en, String ar) => isArabic.value ? ar : en;
}