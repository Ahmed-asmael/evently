import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../core/event_store.dart';
import '../models/event.dart';
import '../widgets/category_bar.dart';
import '../widgets/cover_image.dart';
import '../widgets/primary_button.dart';

class EventFormScreen extends StatefulWidget {
  final Event? event;

  const EventFormScreen({super.key, this.event});

  @override
  State<EventFormScreen> createState() => _EventFormScreenState();
}

class _EventFormScreenState extends State<EventFormScreen> {
  late Category category = widget.event?.category ?? categories.first;
  late final title = TextEditingController(text: widget.event?.title);
  late final description =
  TextEditingController(text: widget.event?.description);
  late DateTime? date = widget.event?.date;
  late TimeOfDay? time =
  date == null ? null : TimeOfDay.fromDateTime(date!);

  @override
  void dispose() {
    title.dispose();
    description.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final result = await showDatePicker(
      context: context,
      initialDate: date ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (result != null && mounted) setState(() => date = result);
  }

  Future<void> pickTime() async {
    final result = await showTimePicker(
      context: context,
      initialTime: time ?? TimeOfDay.now(),
    );
    if (result != null && mounted) setState(() => time = result);
  }

  void save() {
    if (title.text.trim().isEmpty ||
        description.text.trim().isEmpty ||
        date == null ||
        time == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppSettings.text('Fill all fields', 'املا كل البيانات'),
          ),
        ),
      );
      return;
    }

    final full = DateTime(
      date!.year,
      date!.month,
      date!.day,
      time!.hour,
      time!.minute,
    );
    final event = widget.event;

    if (event == null) {
      EventStore.add(
        Event(
          category: category,
          title: title.text.trim(),
          description: description.text.trim(),
          date: full,
        ),
      );
    } else {
      event.category = category;
      event.title = title.text.trim();
      event.description = description.text.trim();
      event.date = full;
      EventStore.refresh();
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppSettings.text;
    final isEdit = widget.event != null;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          isEdit ? t('Edit event', 'تعديل الحدث') : t('Add event', 'إضافة حدث'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CoverImage(category: category),
          const SizedBox(height: 12),
          CategoryBar(
            selected: category,
            onSelected: (value) => setState(() => category = value!),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: title,
            decoration: InputDecoration(
              labelText: t('Title', 'العنوان'),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: description,
            maxLines: 5,
            decoration: InputDecoration(
              labelText: t('Description', 'الوصف'),
              border: const OutlineInputBorder(),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_month),
            title: Text(t('Event Date', 'تاريخ الحدث')),
            trailing: TextButton(
              onPressed: pickDate,
              child: Text(
                date == null ? t('Choose date', 'اختار') : formatDate(date!),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.access_time),
            title: Text(t('Event Time', 'وقت الحدث')),
            trailing: TextButton(
              onPressed: pickTime,
              child: Text(time?.format(context) ?? t('Choose time', 'اختار')),
            ),
          ),
          PrimaryButton(
            label: isEdit
                ? t('Update event', 'حفظ التعديل')
                : t('Add event', 'إضافة حدث'),
            onPressed: save,
          ),
        ],
      ),
    );
  }
}