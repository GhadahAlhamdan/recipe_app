part of 'recipe_bloc_bloc.dart';


@immutable
sealed class RecipeBlocEvent {}

class LoadRecipesEvent extends RecipeBlocEvent {}


class AddRecipeEvent extends RecipeBlocEvent {
  final RecipeModel recipe;
  AddRecipeEvent(this.recipe);
}

class FilterRecipesByCategoryEvent extends RecipeBlocEvent {
  final String category;
  FilterRecipesByCategoryEvent(this.category);
}

class DeleteRecipeEvent extends RecipeBlocEvent {
  final String recipeId;
  DeleteRecipeEvent(this.recipeId);
}

class FilterRecipesByTitleEvent extends RecipeBlocEvent {
  final String query;
  FilterRecipesByTitleEvent(this.query);
}
