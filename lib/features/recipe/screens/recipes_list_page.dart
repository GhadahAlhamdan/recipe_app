import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:animations/animations.dart';
import 'package:recipe_app/features/recipe/bloc/recipe_bloc_bloc.dart';
import 'package:recipe_app/features/recipe/screens/recipe_detail_page.dart';
import '../widgets/tab_widget.dart';
import '../widgets/search_widget.dart';

class RecipesListPage extends StatelessWidget {
  const RecipesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RecipeBlocBloc>();
    final TextEditingController searchController = TextEditingController();

    final tabs = [
      TabItem(imagePath: 'assets/icons/all.png', label: "All"),
      TabItem(imagePath: 'assets/icons/breakfast.png', label: "Breakfast"),
      TabItem(imagePath: 'assets/icons/lunch.png', label: "Lunch"),
      TabItem(imagePath: 'assets/icons/dinner.png', label: "Dinner"),
      TabItem(imagePath: 'assets/icons/dessert.png', label: "Desserts"),
    ];

    return Scaffold(
      backgroundColor: Color(0xFFF0F0F0),
      appBar: AppBar(
        backgroundColor: Color(0xFFF0F0F0),
        title: Text(
          "Find your favorite dish ✨",
          style: TextStyle(
            fontSize: 26,
            color: Color(0xFF0A400C),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF0A400C),
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () => context.push('/add_recipe'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: SearchBarFilter(controller: searchController),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: CustomTabsRow(
              tabs: tabs,
              onTap: (index) {
                final category = tabs[index].label;
                bloc.add(FilterRecipesByCategoryEvent(category));
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<RecipeBlocBloc, RecipeBlocState>(
              builder: (context, state) {
                if (state is RecipesLoadInProgressState) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is RecipesLoadSuccessState) {
                  final recipes = state.filteredRecipes;
                  if (recipes.isEmpty) {
                    return Center(child: Text("No recipes found."));
                  }
                  return GridView.builder(
                    padding: EdgeInsets.all(12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.72,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: recipes.length,
                    itemBuilder: (context, index) {
                      final recipe = recipes[index];
                      return OpenContainer(
                        closedElevation: 4,
                        openElevation: 0,
                        closedColor: Colors.white,
                        openColor: Colors.white,
                        transitionDuration: Duration(milliseconds: 500),
                        closedShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        openBuilder: (context, _) =>
                            RecipeDetailsPage(recipe: recipe),
                        closedBuilder: (context, openContainer) =>
                            GestureDetector(
                          onTap: openContainer,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(15),
                                    ),
                                    child: recipe.imagePath != null
                                        ? recipe.imagePath!.startsWith('assets/')
                                            ? Image.asset(
                                                recipe.imagePath!,
                                                fit: BoxFit.cover,
                                                width: double.infinity,
                                              )
                                            : Image.file(
                                                File(recipe.imagePath!),
                                                fit: BoxFit.cover,
                                                width: double.infinity,
                                              )
                                        : Placeholder(),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Text(
                                        recipe.title,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        recipe.category,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.grey,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                } else if (state is RecipesLoadFailureState) {
                  return Center(child: Text(state.message));
                }
                return SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}
