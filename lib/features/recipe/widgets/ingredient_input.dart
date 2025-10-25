import 'package:flutter/material.dart';

class IngredientInput extends StatelessWidget {
  final ValueNotifier<List<String>> ingredientsNotifier;
  IngredientInput({super.key, required this.ingredientsNotifier});

  final TextEditingController controller = TextEditingController();

  void addIngredient() {
    if (controller.text.trim().isEmpty) return;
    ingredientsNotifier.value = [...ingredientsNotifier.value, controller.text];
    controller.clear();
  }

  void removeIngredient(int index) {
    final list = [...ingredientsNotifier.value];
    list.removeAt(index);
    ingredientsNotifier.value = list;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Ingredients", style: TextStyle(fontSize: 16)),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(hintText: "Add ingredient"),
              ),
            ),
            IconButton(
              icon: Icon(Icons.add_circle, color: Colors.green),
              onPressed: addIngredient,
            ),
          ],
        ),
        ValueListenableBuilder<List<String>>(
          valueListenable: ingredientsNotifier,
          builder: (context, list, _) => Column(
            children: list
                .asMap()
                .entries
                .map(
                  (e) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text("- ${e.value}"),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => removeIngredient(e.key),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}
