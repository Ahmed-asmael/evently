import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../core/event_store.dart';
import '../widgets/app_field.dart';
import '../widgets/event_card.dart';

class FavoriteTab extends StatefulWidget {
  const FavoriteTab({super.key});

  @override
  State<FavoriteTab> createState() => _FavoriteTabState();
}

class _FavoriteTabState extends State<FavoriteTab> {
  final search = TextEditingController();

  @override
  void initState() {
    super.initState();
    search.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final events = EventStore.events.value.where(
          (e) =>
      e.isFavorite &&
          e.title.toLowerCase().contains(search.text.toLowerCase()),
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        AppField(
          hint: AppSettings.text('Search for event', 'دور على حدث'),
          icon: Icons.search,
          controller: search,
        ),
        for (final event in events) EventCard(event: event),
      ],
    );
  }
}