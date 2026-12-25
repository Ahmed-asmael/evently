import 'package:flutter/material.dart';
import '../core/event_store.dart';
import '../models/event.dart';
import '../screens/event_details_screen.dart';
import 'cover_image.dart';

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => EventDetailsScreen(event: event)),
        ),
        child: Stack(
          children: [
            CoverImage(category: event.category),
            PositionedDirectional(
              top: 8,
              start: 8,
              child: Chip(
                backgroundColor: colors.surface,
                label: Text('${event.date.day}/${event.date.month}'),
              ),
            ),
            Positioned(
              left: 8,
              right: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsetsDirectional.only(start: 12),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(child: Text(event.title)),
                    IconButton(
                      onPressed: () {
                        event.isFavorite = !event.isFavorite;
                        EventStore.refresh();
                      },
                      color: colors.primary,
                      icon: Icon(
                        event.isFavorite ? Icons.favorite : Icons.favorite_border,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}