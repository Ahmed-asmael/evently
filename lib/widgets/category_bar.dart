import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../models/event.dart';

class CategoryBar extends StatelessWidget {
  final Category? selected;
  final bool showAll;
  final ValueChanged<Category?> onSelected;

  const CategoryBar({
    super.key,
    required this.selected,
    required this.onSelected,
    this.showAll = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final items = <Category?>[if (showAll) null, ...categories];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final item in items)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: ChoiceChip(
                selected: item == selected,
                onSelected: (_) => onSelected(item),
                showCheckmark: false,
                selectedColor: colors.primary,
                backgroundColor: colors.surface,
                labelStyle: TextStyle(
                  color: item == selected ? Colors.white : colors.onSurface,
                ),
                avatar: Icon(
                  item?.icon ?? Icons.grid_view,
                  color: item == selected ? Colors.white : colors.primary,
                ),
                label: Text(item?.name ?? AppSettings.text('All', 'الكل')),
              ),
            ),
        ],
      ),
    );
  }
}