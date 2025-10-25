import 'package:flutter/material.dart';

class CategoryDropdown extends StatelessWidget {
  final ValueNotifier<String> categoryNotifier;
  const CategoryDropdown({super.key, required this.categoryNotifier});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: categoryNotifier,
      builder: (context, value, _) => DropdownButtonFormField<String>(
        initialValue: value,
        items: [
          DropdownMenuItem(value: 'Breakfast', child: Text('Breakfast')),
          DropdownMenuItem(value: 'Lunch', child: Text('Lunch')),
          DropdownMenuItem(value: 'Dinner', child: Text('Dinner')),
          DropdownMenuItem(value: 'Desserts', child: Text('Desserts')),
        ],
        onChanged: (val) {
          if (val != null) categoryNotifier.value = val;
        },
      ),
    );
  }
}
