import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:recipe_app/features/recipe/bloc/recipe_bloc_bloc.dart';
import 'package:recipe_app/features/recipe/widgets/category_dropdown.dart';
import 'package:recipe_app/features/recipe/widgets/imape_picker_widget.dart';
import 'package:recipe_app/features/recipe/widgets/ingredient_input.dart';
import 'package:recipe_app/features/recipe/widgets/step_input.dart';
import 'package:recipe_app/models/recipe_model.dart';
import 'package:uuid/uuid.dart';

class AddRecipePage extends StatelessWidget {
  AddRecipePage({super.key});
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  final categoryNotifier = ValueNotifier<String>('Breakfast');
  final ingredientsNotifier = ValueNotifier<List<String>>([]);
  final stepsNotifier = ValueNotifier<List<String>>([]);
  final imageNotifier = ValueNotifier<String?>(null);

  void submitRecipe(BuildContext context) {
    final bloc = context.read<RecipeBlocBloc>();
    if (!_formKey.currentState!.validate()) return;

    final recipe = RecipeModel(
      id: Uuid().v4(),
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      category: categoryNotifier.value,
      ingredients: ingredientsNotifier.value,
      steps: stepsNotifier.value,
      imagePath: imageNotifier.value,
    );

    bloc.add(AddRecipeEvent(recipe));
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F0F0),
      appBar: AppBar(
        title: Text(
          "Add Recipe",
          style: TextStyle(
            fontSize: 28,
            color: Color(0xFF0A400C),
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Color(0xFFF0F0F0),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(labelText: "Title"),
                validator: (value) =>
                    value!.isEmpty ? "Title is required" : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: descriptionController,
                decoration: InputDecoration(labelText: "Description"),
                validator: (value) =>
                    value!.isEmpty ? "Description is required" : null,
              ),
              SizedBox(height: 12),

              CategoryDropdown(categoryNotifier: categoryNotifier),
              SizedBox(height: 20),

              IngredientInput(ingredientsNotifier: ingredientsNotifier),

              SizedBox(height: 20),

              StepInput(stepsNotifier: stepsNotifier),

              SizedBox(height: 20),

              ImagePickerWidget(imageNotifier: imageNotifier),

              SizedBox(height: 40),

              ElevatedButton(
                onPressed: () => submitRecipe(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF0A400C),
                ),
                child: Text(
                  "Add Recipe",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
