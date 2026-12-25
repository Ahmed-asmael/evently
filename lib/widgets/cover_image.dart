import 'package:flutter/material.dart';
import '../models/event.dart';

class CoverImage extends StatelessWidget {
  final Category category;

  const CoverImage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final suffix = Theme.of(context).brightness == Brightness.dark ? '_dark' : '';

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 1.85,
        child: Image.asset(
          'assets/images/${category.id}$suffix.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}