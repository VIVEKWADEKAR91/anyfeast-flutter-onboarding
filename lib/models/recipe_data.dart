// FILE: lib/models/recipe_data.dart
class RecipeData {
  final String id;
  final String name;
  final String category;
  final int calories;
  final int prepTime;
  final int cookTime;
  final String difficulty;
  final List<String> ingredients;
  final List<String> steps;
  final Map<String, dynamic> nutrition;

  RecipeData({
    required this.id,
    required this.name,
    required this.category,
    required this.calories,
    required this.prepTime,
    required this.cookTime,
    required this.difficulty,
    required this.ingredients,
    required this.steps,
    required this.nutrition,
  });

  static List<RecipeData> getSampleRecipes() {
    return [
      RecipeData(
        id: '1',
        name: 'Grilled Chicken Salad',
        category: 'Lunch',
        calories: 350,
        prepTime: 15,
        cookTime: 20,
        difficulty: 'Easy',
        ingredients: [
          '200g chicken breast',
          '100g mixed greens',
          '50g cherry tomatoes',
          '1 cucumber',
          'Olive oil',
          'Lemon juice',
        ],
        steps: [
          'Season chicken with salt and pepper',
          'Grill chicken for 8-10 minutes per side',
          'Chop vegetables',
          'Mix greens with vegetables',
          'Slice chicken and add to salad',
          'Drizzle with olive oil and lemon juice',
        ],
        nutrition: {
          'protein': '35g',
          'carbs': '12g',
          'fat': '18g',
          'fiber': '4g',
        },
      ),
      RecipeData(
        id: '2',
        name: 'Vegetable Stir Fry',
        category: 'Dinner',
        calories: 280,
        prepTime: 10,
        cookTime: 15,
        difficulty: 'Easy',
        ingredients: [
          'Mixed vegetables 300g',
          'Soy sauce 2 tbsp',
          'Garlic 3 cloves',
          'Ginger 1 inch',
          'Sesame oil 1 tsp',
          'Rice noodles 200g',
        ],
        steps: [
          'Boil rice noodles according to package',
          'Heat oil in wok',
          'Add garlic and ginger',
          'Add vegetables and stir fry',
          'Add soy sauce',
          'Toss with noodles',
        ],
        nutrition: {
          'protein': '12g',
          'carbs': '45g',
          'fat': '8g',
          'fiber': '6g',
        },
      ),
      RecipeData(
        id: '3',
        name: 'Protein Smoothie Bowl',
        category: 'Breakfast',
        calories: 320,
        prepTime: 10,
        cookTime: 0,
        difficulty: 'Easy',
        ingredients: [
          'Banana 1',
          'Berries 100g',
          'Protein powder 30g',
          'Almond milk 200ml',
          'Granola 50g',
          'Chia seeds 1 tbsp',
        ],
        steps: [
          'Blend banana, berries, protein powder, and milk',
          'Pour into bowl',
          'Top with granola',
          'Sprinkle chia seeds',
          'Add fresh berries on top',
        ],
        nutrition: {
          'protein': '28g',
          'carbs': '42g',
          'fat': '6g',
          'fiber': '8g',
        },
      ),
    ];
  }
}