import '../models/allergen.dart';
import '../models/child_profile.dart';
import '../models/meal.dart';
import '../models/meal_suggestion.dart';
import '../models/age_category.dart';

class SmartSuggestionRepository {
  const SmartSuggestionRepository();

  List<MealSuggestion> get allSuggestions => List.unmodifiable(_suggestions);

  static const _suggestions = <MealSuggestion>[
    MealSuggestion(
      id: 'soft-oats',
      title: 'Soft banana oats',
      description: 'Creamy oats with mashed banana.',
      type: MealType.breakfast,
      ingredients: ['Rolled oats', 'Banana', 'Milk'],
      prepMinutes: 10,
      allergens: [Allergen.milk],
      dietaryTags: ['vegetarian'],
    ),
    MealSuggestion(
      id: 'fruit-yogurt',
      title: 'Fruit yogurt bowl',
      description: 'Fresh fruit with plain yogurt.',
      type: MealType.morningSnack,
      ingredients: ['Apple', 'Banana', 'Yogurt'],
      prepMinutes: 5,
      allergens: [Allergen.milk],
      dietaryTags: ['vegetarian'],
    ),
    MealSuggestion(
      id: 'vegetable-khichdi',
      title: 'Vegetable khichdi',
      description: 'Soft rice and lentils with vegetables.',
      type: MealType.lunch,
      ingredients: ['Rice', 'Moong dal', 'Carrot', 'Peas'],
      prepMinutes: 35,
      dietaryTags: ['vegetarian', 'vegan'],
    ),
    MealSuggestion(
      id: 'paneer-wrap',
      title: 'Paneer vegetable wrap',
      description: 'A soft wholegrain wrap with paneer and vegetables.',
      type: MealType.lunch,
      ingredients: ['Wholewheat wrap', 'Paneer', 'Carrot', 'Cucumber'],
      prepMinutes: 15,
      allergens: [Allergen.wheat, Allergen.milk],
      dietaryTags: ['vegetarian'],
    ),
    MealSuggestion(
      id: 'egg-vegetable-muffin',
      title: 'Egg vegetable muffin',
      description: 'A soft baked egg and vegetable snack.',
      type: MealType.eveningSnack,
      ingredients: ['Egg', 'Spinach', 'Carrot'],
      prepMinutes: 20,
      allergens: [Allergen.egg],
      dietaryTags: ['vegetarian'],
    ),
    MealSuggestion(
      id: 'chickpea-bites',
      title: 'Soft chickpea bites',
      description: 'Mild chickpea patties with vegetables.',
      type: MealType.eveningSnack,
      ingredients: ['Chickpeas', 'Carrot', 'Oats'],
      prepMinutes: 25,
      dietaryTags: ['vegetarian', 'vegan'],
    ),
    MealSuggestion(
      id: 'dal-rice',
      title: 'Dal rice bowl',
      description: 'A gentle lentil and rice dinner.',
      type: MealType.dinner,
      ingredients: ['Rice', 'Toor dal', 'Spinach'],
      prepMinutes: 35,
      dietaryTags: ['vegetarian', 'vegan'],
    ),
    MealSuggestion(
      id: 'chicken-rice',
      title: 'Tender chicken rice',
      description: 'Soft chicken with rice and vegetables.',
      type: MealType.dinner,
      ingredients: ['Chicken', 'Rice', 'Peas', 'Carrot'],
      prepMinutes: 40,
      dietaryTags: ['non-vegetarian'],
    ),
    MealSuggestion(
      id: 'fish-rice',
      title: 'Mild fish rice',
      description: 'Tender fish served with vegetable rice.',
      type: MealType.dinner,
      ingredients: ['White fish', 'Rice', 'Peas'],
      prepMinutes: 35,
      allergens: [Allergen.fish],
      dietaryTags: ['non-vegetarian'],
    ),
    MealSuggestion(
      id: 'tofu-rice',
      title: 'Tofu vegetable rice',
      description: 'Soft tofu with rice and colourful vegetables.',
      type: MealType.dinner,
      ingredients: ['Tofu', 'Rice', 'Carrot', 'Peas'],
      prepMinutes: 25,
      allergens: [Allergen.soy],
      dietaryTags: ['vegetarian', 'vegan'],
    ),
  ];

  List<MealSuggestion> suggestionsFor(ChildProfile profile) {
    final category = profile.ageCategory;
    final allergies = profile.allergies
        .map((item) => item.trim().toLowerCase())
        .toSet();
    final preferences = profile.dietaryPreferences
        .map((item) => item.trim().toLowerCase())
        .toSet();

    return _suggestions.where((suggestion) {
      if (!_fitsAge(suggestion, category)) {
        return false;
      }
      if (_containsRecordedAllergen(suggestion, allergies)) {
        return false;
      }
      if (!_fitsPreferences(suggestion, preferences)) {
        return false;
      }
      return true;
    }).toList();
  }

  bool _fitsAge(MealSuggestion suggestion, AgeCategory? category) {
    if (category == null) {
      return false;
    }
    if (category == AgeCategory.ages2To3) {
      return suggestion.id != 'paneer-wrap' &&
          suggestion.id != 'egg-vegetable-muffin';
    }
    return true;
  }

  bool _containsRecordedAllergen(
    MealSuggestion suggestion,
    Set<String> allergies,
  ) {
    return suggestion.allergens.any(
      (allergen) => allergies.contains(allergen.label.toLowerCase()),
    );
  }

  bool _fitsPreferences(MealSuggestion suggestion, Set<String> preferences) {
    if (preferences.isEmpty) {
      return true;
    }
    final wantsVegetarian = preferences.contains('vegetarian');
    final wantsVegan = preferences.contains('vegan');
    final wantsNonVegetarian = preferences.contains('non-vegetarian');

    if (wantsVegan) {
      return suggestion.dietaryTags.contains('vegan');
    }
    if (wantsVegetarian) {
      return suggestion.dietaryTags.contains('vegetarian');
    }
    if (wantsNonVegetarian) {
      return suggestion.dietaryTags.contains('non-vegetarian');
    }
    return true;
  }
}
