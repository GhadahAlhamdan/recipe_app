import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:recipe_app/features/recipe/repository/recipe_repository.dart';
import 'package:recipe_app/models/recipe_model.dart' show RecipeModel;

part 'recipe_bloc_event.dart';
part 'recipe_bloc_state.dart';

class RecipeBlocBloc extends Bloc<RecipeBlocEvent, RecipeBlocState> {
  final RecipeRepository _repository;
  String _currentCategory = 'All';
  String _searchQuery = '';

  RecipeBlocBloc(this._repository) : super(RecipeBlocInitial()) {
    on<LoadRecipesEvent>(_onLoadRecipes);
    on<AddRecipeEvent>(_onAddRecipe);
    on<FilterRecipesByCategoryEvent>(_onFilterRecipes);
    on<FilterRecipesByTitleEvent>(_onFilterByTitle);
    on<DeleteRecipeEvent>(_onDeleteRecipe);
  }

  Future<void> _onLoadRecipes(
    LoadRecipesEvent event,
    Emitter<RecipeBlocState> emit,
  ) async {
    emit(RecipesLoadInProgressState());
    try {
      final recipes = await _repository.loadRecipes();
      emit(RecipesLoadSuccessState(
          recipes: recipes, filteredRecipes: recipes));
    } catch (e) {
      emit(RecipesLoadFailureState(message: e.toString()));
    }
  }

  Future<void> _onAddRecipe(
    AddRecipeEvent event,
    Emitter<RecipeBlocState> emit,
  ) async {
    if (state is RecipesLoadSuccessState) {
      final currentState = state as RecipesLoadSuccessState;
      final updatedRecipes = [...currentState.recipes, event.recipe];
      await _repository.addRecipe(event.recipe);
      emit(RecipesLoadSuccessState(
          recipes: updatedRecipes, filteredRecipes: _applyFilters(updatedRecipes)));
    }
  }

  void _onFilterRecipes(
    FilterRecipesByCategoryEvent event,
    Emitter<RecipeBlocState> emit,
  ) {
    _currentCategory = event.category;
    if (state is RecipesLoadSuccessState) {
      final currentState = state as RecipesLoadSuccessState;
      emit(RecipesLoadSuccessState(
          recipes: currentState.recipes,
          filteredRecipes: _applyFilters(currentState.recipes)));
    }
  }

  void _onFilterByTitle(
    FilterRecipesByTitleEvent event,
    Emitter<RecipeBlocState> emit,
  ) {
    _searchQuery = event.query;
    if (state is RecipesLoadSuccessState) {
      final currentState = state as RecipesLoadSuccessState;
      emit(RecipesLoadSuccessState(
          recipes: currentState.recipes,
          filteredRecipes: _applyFilters(currentState.recipes)));
    }
  }

  List<RecipeModel> _applyFilters(List<RecipeModel> recipes) {
    var filtered = recipes;

    // Category filter
    if (_currentCategory != 'All') {
      filtered =
          filtered.where((r) => r.category == _currentCategory).toList();
    }

    // Search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((r) => r.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return filtered;
  }

  Future<void> _onDeleteRecipe(
    DeleteRecipeEvent event,
    Emitter<RecipeBlocState> emit,
  ) async {
    if (state is RecipesLoadSuccessState) {
      final currentState = state as RecipesLoadSuccessState;
      await _repository.deleteRecipe(event.recipeId);
      final updatedRecipes =
          currentState.recipes.where((r) => r.id != event.recipeId).toList();

      emit(RecipesLoadSuccessState(
          recipes: updatedRecipes, filteredRecipes: _applyFilters(updatedRecipes)));
    }
  }
}
