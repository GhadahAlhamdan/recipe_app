part of 'recipe_bloc_bloc.dart';

@immutable
sealed class RecipeBlocState {}

final class RecipeBlocInitial extends RecipeBlocState {}
class RecipesLoadInProgressState extends RecipeBlocState {}

class RecipesLoadSuccessState extends RecipeBlocState {
  final List<RecipeModel> recipes;
  final List<RecipeModel> filteredRecipes;

  RecipesLoadSuccessState({
    required this.recipes,
    required this.filteredRecipes,
  });
}

class RecipesLoadFailureState extends RecipeBlocState {
  final String message;
  RecipesLoadFailureState({required this.message});
}