import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../core/event_store.dart';
import '../models/event.dart';
import '../widgets/category_bar.dart';
import '../widgets/event_card.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  Category? selected;

  @override
  Widget build(BuildContext context) {
    final events = EventStore.events.value
        .where((e) => selected == null || e.category == selected);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(AppSettings.text('Welcome Back', 'أهلا بيك')),
        const Text(
          'John Safwat',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        CategoryBar(
          selected: selected,
          showAll: true,
          onSelected: (value) => setState(() => selected = value),
        ),
        const SizedBox(height: 12),
        for (final event in events) EventCard(event: event),
      ],
    );
  }
}