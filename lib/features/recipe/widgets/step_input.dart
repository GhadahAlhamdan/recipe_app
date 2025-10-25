import 'package:flutter/material.dart';

class StepInput extends StatelessWidget {
  final ValueNotifier<List<String>> stepsNotifier;
  StepInput({super.key, required this.stepsNotifier});

  final TextEditingController controller = TextEditingController();

  void addStep() {
    if (controller.text.trim().isEmpty) return;
    stepsNotifier.value = [...stepsNotifier.value, controller.text];
    controller.clear();
  }

  void removeStep(int index) {
    final list = [...stepsNotifier.value];
    list.removeAt(index);
    stepsNotifier.value = list;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Steps", style: TextStyle(fontSize: 16)),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(hintText: "Add step"),
              ),
            ),
            IconButton(
              icon: Icon(Icons.add_circle, color: Colors.green),
              onPressed: addStep,
            ),
          ],
        ),
        ValueListenableBuilder<List<String>>(
          valueListenable: stepsNotifier,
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
                      onPressed: () => removeStep(e.key),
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
