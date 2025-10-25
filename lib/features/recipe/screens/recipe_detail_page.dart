import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/features/recipe/bloc/recipe_bloc_bloc.dart';
import 'package:recipe_app/models/recipe_model.dart';

class RecipeDetailsPage extends StatelessWidget {
  final RecipeModel recipe;
  const RecipeDetailsPage({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RecipeBlocBloc>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          recipe.title,
          style: TextStyle(
            color: Color(0xFF0A400C),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: Padding(
          padding: EdgeInsets.only(left: 16.0),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFF0F0F0),
              ),
              child: Icon(Icons.arrow_back, color: Color(0xFF0A400C)),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text("Delete Recipe"),
                    content: Text(
                      "Are you sure you want to delete this recipe?",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text(
                          "Delete",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );

                if (confirm == true) {
                  bloc.add(DeleteRecipeEvent(recipe.id));
                  Navigator.pop(context);
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF0F0F0),
                ),
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.delete_outline,
                    color: Color(0xFF0A400C),
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          if (recipe.imagePath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: recipe.imagePath!.startsWith('assets/')
                  ? Image.asset(
                      recipe.imagePath!,
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : Image.file(
                      File(recipe.imagePath!),
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
            )
          else
            Placeholder(fallbackHeight: 220),
          SizedBox(height: 16),
          Text(
            recipe.category,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 8),
          Text(recipe.description, style: TextStyle(fontSize: 16)),
          SizedBox(height: 16),
          Text(
            "Ingredients",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
          ),
          SizedBox(height: 6),
          ...recipe.ingredients.map(
            (i) => Text("- $i", style: TextStyle(fontSize: 15)),
          ),
          SizedBox(height: 16),
          Text(
            "Steps",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
          ),
          SizedBox(height: 6),
          ...recipe.steps.map(
            (s) => Text("- $s", style: TextStyle(fontSize: 15)),
          ),
        ],
      ),
    );
  }
}
