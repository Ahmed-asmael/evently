import 'package:flutter/material.dart';
import '../core/app_settings.dart';

class Category {
  final String id;
  final String en;
  final String ar;
  final IconData icon;

  const Category(this.id, this.en, this.ar, this.icon);

  String get name => AppSettings.text(en, ar);
}

const categories = [
  Category('book_club', 'Book club', 'نادي الكتاب', Icons.menu_book),
  Category('sport', 'Sport', 'رياضة', Icons.directions_bike),
  Category('birthday', 'Birthday', 'عيد ميلاد', Icons.cake_outlined),
  Category('meeting', 'Meeting', 'اجتماع', Icons.groups_outlined),
  Category('exhibition', 'Exhibition', 'معرض', Icons.museum_outlined),
];

class Event {
  Category category;
  String title;
  String description;
  DateTime date;
  bool isFavorite;

  Event({
    required this.category,
    required this.title,
    required this.description,
    required this.date,
    this.isFavorite = false,
  });
}

String formatDate(DateTime date) => '${date.day}/${date.month}/${date.year}';