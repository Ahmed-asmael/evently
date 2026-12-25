import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double width;

  const AppLogo({super.key, this.width = 140});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/evently_logo.png',
      width: width,
      color: Theme.of(context).colorScheme.primary,
    );
  }
}