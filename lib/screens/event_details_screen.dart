import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../core/event_store.dart';
import '../models/event.dart';
import '../widgets/cover_image.dart';
import 'event_form_screen.dart';

class EventDetailsScreen extends StatelessWidget {
  final Event event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final t = AppSettings.text;

    return ListenableBuilder(
      listenable: EventStore.events,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(t('Event details', 'تفاصيل الحدث')),
          actions: [
            IconButton(
              color: colors.primary,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EventFormScreen(event: event),
                ),
              ),
            ),
            IconButton(
              color: colors.error,
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                Navigator.pop(context);
                EventStore.remove(event);
              },
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CoverImage(category: event.category),
            const SizedBox(height: 16),
            Text(event.title, style: const TextStyle(fontSize: 18)),
            Card(
              color: colors.surface,
              child: ListTile(
                leading: Icon(Icons.calendar_month, color: colors.primary),
                title: Text(formatDate(event.date)),
                subtitle: Text(
                  TimeOfDay.fromDateTime(event.date).format(context),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(t('Description', 'الوصف')),
            Card(
              color: colors.surface,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(event.description),
              ),
            ),
          ],
        ),
      ),
    );
  }
}