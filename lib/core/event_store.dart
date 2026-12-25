import 'package:flutter/material.dart';
import '../models/event.dart';

class EventStore {
  static final events = ValueNotifier<List<Event>>([
    Event(
      category: categories[2],
      title: 'This is a Birthday Party',
      description: 'Come and celebrate with us.',
      date: DateTime(2027, 1, 21, 12, 12),
      isFavorite: true,
    ),
    Event(
      category: categories[3],
      title: 'Meeting for Updating The Development Method',
      description: 'Team meeting.',
      date: DateTime(2027, 1, 22, 10, 0),
    ),
  ]);

  static void add(Event event) => events.value = [...events.value, event];

  static void remove(Event event) =>
      events.value = events.value.where((e) => e != event).toList();

  static void refresh() => events.value = [...events.value];
}