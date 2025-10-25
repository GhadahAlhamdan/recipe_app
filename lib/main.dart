import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/router/app_router.dart';
import 'features/recipe/bloc/recipe_bloc_bloc.dart';
import 'features/recipe/repository/recipe_repository.dart';

void main() {
  final recipeRepository = RecipeRepository();
  runApp(MyApp(repository: recipeRepository));
}

class MyApp extends StatelessWidget {
  final RecipeRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    final router = AppRouter.getRouter();

    return BlocProvider(
      create: (_) => RecipeBlocBloc(repository)..add(LoadRecipesEvent()),
      child: MaterialApp.router(
        routerConfig: router,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'Bricolage Grotesque',
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A400C)),
          useMaterial3: true,
        ),
      ),
    );
  }
}
