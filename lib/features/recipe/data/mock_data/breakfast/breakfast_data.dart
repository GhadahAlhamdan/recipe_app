import 'package:recipe_app/models/recipe_model.dart';

final breakfastMockData = [
  RecipeModel(
    id: 'b1',
    title: 'Pancakes',
    description: 'Fluffy homemade pancakes served with syrup.',
    ingredients: [
      '1 1/2 cups all-purpose flour',
      '3 1/2 tsp baking powder',
      '1 tsp salt',
      '1 tbsp sugar',
      '1 1/4 cups milk',
      '1 egg',
      '3 tbsp melted butter',
    ],
    steps: [
      'In a large bowl, sift together the flour, baking powder, salt, and sugar.',
      'Make a well in the center and pour in the milk, egg, and melted butter; mix until smooth.',
      'Heat a lightly oiled griddle or frying pan over medium-high heat.',
      'Pour or scoop the batter onto the griddle, using approximately 1/4 cup for each pancake.',
      'Brown on both sides and serve hot with syrup or toppings of your choice.',
    ],
    category: 'Breakfast',
    imagePath: 'assets/images/pancake.jpeg',
  ),
  RecipeModel(
    id: 'b2',
    title: 'Omelette',
    description: 'A classic egg omelette with vegetables.',
    ingredients: ['Eggs', 'Tomato', 'Onion', 'Salt', 'Pepper'],
    steps: ['Beat eggs', 'Add veggies', 'Cook in pan'],
    category: 'Breakfast',
    imagePath: 'assets/images/omelette.png',
  ),
];
