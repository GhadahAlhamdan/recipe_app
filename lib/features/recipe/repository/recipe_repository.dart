import 'package:recipe_app/features/recipe/data/mock_data/breakfast/breakfast_data.dart';
import 'package:recipe_app/features/recipe/data/mock_data/desserts/desserts_data.dart';
import 'package:recipe_app/features/recipe/data/mock_data/dinner/dinner_data.dart';
import 'package:recipe_app/features/recipe/data/mock_data/lunch/lunch_data.dart';
import 'package:recipe_app/models/recipe_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RecipeRepository {
  static const _key = 'saved_recipes';

  Future<List<RecipeModel>> loadRecipes() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getStringList(_key) ?? [];
    final savedRecipes = savedData
        .map((jsonString) {
          try {
            return RecipeModelMapper.fromJson(jsonString);
          } catch (_) {
            return null;
          }
        })
        .whereType<RecipeModel>()
        .toList();

    final mockData = [
      ...breakfastMockData,
      ...lunchMockData,
      ...dinnerMockData,
      ...dessertMockData,
    ];

    return [...mockData, ...savedRecipes];
  }

  Future<void> addRecipe(RecipeModel recipe) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getStringList(_key) ?? [];

    savedData.add(recipe.toJson());
    await prefs.setStringList(_key, savedData);
  }

  Future<void> deleteRecipe(String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getStringList(_key) ?? [];

    final updatedData = savedData
        .map((jsonString) {
          try {
            return RecipeModelMapper.fromJson(jsonString);
          } catch (_) {
            return null;
          }
        })
        .where((r) => r != null && r.id != id)
        .map((r) => r!.toJson())
        .toList();

    await prefs.setStringList(_key, updatedData);
  }
}
