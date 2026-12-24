import '../models/allergen.dart';
import '../models/nutrition_information.dart';
import '../models/recipe_detail.dart';

class RecipeCatalog {
  const RecipeCatalog();

  static const recipes = <RecipeDetail>[
    RecipeDetail(
      id: 'rava-idli',
      name: 'Rava Idli',
      description: 'Soft steamed semolina cakes with vegetables.',
      ingredients: ['Semolina', 'Curd', 'Carrot', 'Peas'],
      instructions: [
        'Mix semolina and curd; rest for 10 minutes.',
        'Fold in grated vegetables and fruit salt.',
        'Steam in greased idli moulds until firm.',
      ],
      prepMinutes: 25,
      servings: 4,
      nutrition: NutritionInformation(
        calories: 180,
        proteinGrams: 6,
        carbohydrateGrams: 34,
        fatGrams: 2,
        fiberGrams: 4,
      ),
      allergens: [Allergen.milk, Allergen.wheat],
    ),
    RecipeDetail(
      id: 'vegetable-khichdi',
      name: 'Vegetable Khichdi',
      description: 'A soft rice and lentil meal with vegetables.',
      ingredients: ['Rice', 'Moong dal', 'Carrot', 'Peas'],
      instructions: [
        'Rinse rice and moong dal together.',
        'Saute cumin and vegetables.',
        'Cook with water until soft and creamy.',
      ],
      prepMinutes: 35,
      servings: 4,
      nutrition: NutritionInformation(
        calories: 230,
        proteinGrams: 9,
        carbohydrateGrams: 42,
        fatGrams: 3,
        fiberGrams: 6,
      ),
    ),
    RecipeDetail(
      id: 'fruit-yogurt',
      name: 'Fruit Yogurt Bowl',
      description: 'Fresh fruit with creamy yogurt.',
      ingredients: ['Apple', 'Banana', 'Yogurt'],
      instructions: [
        'Cut fruit into small pieces.',
        'Add yogurt.',
        'Mix gently and serve chilled.',
      ],
      prepMinutes: 5,
      servings: 2,
      nutrition: NutritionInformation(
        calories: 150,
        proteinGrams: 5,
        carbohydrateGrams: 28,
        fatGrams: 3,
        fiberGrams: 4,
      ),
      allergens: [Allergen.milk],
    ),
    RecipeDetail(
      id: 'chicken-rice',
      name: 'Tender Chicken Rice',
      description: 'Soft chicken with rice and vegetables.',
      ingredients: ['Chicken', 'Rice', 'Peas', 'Carrot'],
      instructions: [
        'Cook chicken until fully cooked.',
        'Cook rice and vegetables.',
        'Combine and serve in small portions.',
      ],
      prepMinutes: 40,
      servings: 4,
      nutrition: NutritionInformation(
        calories: 320,
        proteinGrams: 24,
        carbohydrateGrams: 38,
        fatGrams: 8,
        fiberGrams: 3,
      ),
    ),
  ];

  List<RecipeDetail> search(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return recipes;
    }
    return recipes
        .where(
          (recipe) =>
              recipe.name.toLowerCase().contains(normalized) ||
              recipe.ingredients.any(
                (ingredient) => ingredient.toLowerCase().contains(normalized),
              ),
        )
        .toList();
  }
}
