import 'package:go_router/go_router.dart';
import 'package:recipe_app/features/recipe/screens/add_recipe_page.dart';
import 'package:recipe_app/features/recipe/screens/recipe_detail_page.dart';
import 'package:recipe_app/features/recipe/screens/recipes_list_page.dart';
import 'package:recipe_app/models/recipe_model.dart';


class AppRouter {
  static GoRouter getRouter() {
    return GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => RecipesListPage(),
        ),
        GoRoute(
          path: '/add_recipe',
          builder: (context, state) => AddRecipePage(),
        ),
        GoRoute(
          path: '/recipe_details',
          builder: (context, state) {
            final recipe = state.extra as RecipeModel;
            return RecipeDetailsPage(recipe: recipe);
          },
        ),
      ],
    );
  }
}
