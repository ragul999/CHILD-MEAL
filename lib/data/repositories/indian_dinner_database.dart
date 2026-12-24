import '../models/allergen.dart';
import '../models/dinner_recipe.dart';

class IndianDinnerDatabase {
  const IndianDinnerDatabase();

  static const recipes = <DinnerRecipe>[
    DinnerRecipe(
      id: 'palak-paneer',
      name: 'Palak Paneer',
      description: 'Soft paneer in a mild spinach gravy.',
      type: DinnerType.vegetarian,
      ingredients: ['Paneer', 'Spinach', 'Tomato', 'Cumin', 'Cream'],
      instructions: [
        'Blanch spinach and blend into a smooth puree.',
        'Cook tomato and cumin, then add the spinach puree.',
        'Fold in paneer cubes and simmer gently.',
      ],
      prepMinutes: 35,
      servings: 4,
      allergens: [Allergen.milk],
    ),
    DinnerRecipe(
      id: 'dal-makhani',
      name: 'Dal Makhani',
      description: 'Slow-cooked black lentils with a creamy finish.',
      type: DinnerType.vegetarian,
      ingredients: [
        'Black lentils',
        'Kidney beans',
        'Tomato',
        'Cream',
        'Cumin',
      ],
      instructions: [
        'Soak lentils and beans overnight, then cook until soft.',
        'Prepare a tomato and cumin base.',
        'Combine and simmer until creamy; finish with a little cream.',
      ],
      prepMinutes: 60,
      servings: 5,
      allergens: [Allergen.milk],
    ),
    DinnerRecipe(
      id: 'mixed-vegetable-curry',
      name: 'Mixed Vegetable Curry',
      description: 'A colourful curry with gentle spices.',
      type: DinnerType.vegetarian,
      ingredients: ['Carrot', 'Beans', 'Peas', 'Potato', 'Tomato'],
      instructions: [
        'Chop vegetables into small, even pieces.',
        'Saute a mild tomato base with cumin.',
        'Add vegetables and simmer until tender.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'chana-masala',
      name: 'Chana Masala',
      description: 'Tender chickpeas in a tomato-based gravy.',
      type: DinnerType.vegetarian,
      ingredients: ['Chickpeas', 'Tomato', 'Onion', 'Cumin', 'Coriander'],
      instructions: [
        'Cook chickpeas until soft.',
        'Saute onion, tomato and cumin.',
        'Add chickpeas and simmer until the gravy thickens.',
      ],
      prepMinutes: 40,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'paneer-bhurji',
      name: 'Paneer Bhurji',
      description: 'Crumbled paneer cooked with vegetables.',
      type: DinnerType.vegetarian,
      ingredients: ['Paneer', 'Tomato', 'Capsicum', 'Peas', 'Cumin'],
      instructions: [
        'Crumble paneer and set aside.',
        'Cook tomato, capsicum and peas with cumin.',
        'Fold in paneer and cook for a few minutes.',
      ],
      prepMinutes: 25,
      servings: 3,
      allergens: [Allergen.milk],
    ),
    DinnerRecipe(
      id: 'vegetable-pulao',
      name: 'Vegetable Pulao',
      description: 'Fragrant rice with mixed vegetables.',
      type: DinnerType.vegetarian,
      ingredients: ['Basmati rice', 'Carrot', 'Peas', 'Beans', 'Cumin'],
      instructions: [
        'Rinse and soak basmati rice.',
        'Saute cumin and vegetables.',
        'Add rice and water; cook until fluffy.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'lentil-stew',
      name: 'Lentil Vegetable Stew',
      description: 'A comforting stew of lentils and vegetables.',
      type: DinnerType.vegetarian,
      ingredients: ['Red lentils', 'Carrot', 'Spinach', 'Tomato', 'Cumin'],
      instructions: [
        'Rinse red lentils and chop vegetables.',
        'Cook lentils, tomato and vegetables together.',
        'Finish with cumin and serve soft.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'soya-curry',
      name: 'Soya Chunk Curry',
      description: 'Protein-rich soya chunks in a mild tomato gravy.',
      type: DinnerType.vegetarian,
      ingredients: ['Soya chunks', 'Tomato', 'Onion', 'Peas', 'Cumin'],
      instructions: [
        'Soak and squeeze soya chunks.',
        'Cook onion, tomato and cumin.',
        'Add soya chunks and peas, then simmer.',
      ],
      prepMinutes: 35,
      servings: 4,
      allergens: [Allergen.soy],
    ),
    DinnerRecipe(
      id: 'vegetable-daliya',
      name: 'Vegetable Daliya',
      description: 'A soft broken-wheat porridge with vegetables.',
      type: DinnerType.vegetarian,
      ingredients: ['Broken wheat', 'Carrot', 'Peas', 'Spinach', 'Cumin'],
      instructions: [
        'Dry-roast broken wheat.',
        'Saute cumin and chopped vegetables.',
        'Add daliya and water; cook until soft.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'aloo-matar',
      name: 'Aloo Matar',
      description: 'Potato and green peas in a gentle tomato gravy.',
      type: DinnerType.vegetarian,
      ingredients: ['Potato', 'Peas', 'Tomato', 'Cumin', 'Coriander'],
      instructions: [
        'Cook potato cubes until almost tender.',
        'Prepare a mild tomato and cumin base.',
        'Add potatoes and peas; simmer until soft.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'baingan-bharta',
      name: 'Baingan Bharta',
      description: 'Roasted aubergine mashed with tomato and spices.',
      type: DinnerType.vegetarian,
      ingredients: ['Aubergine', 'Tomato', 'Onion', 'Cumin', 'Coriander'],
      instructions: [
        'Roast aubergine until soft and peel it.',
        'Mash the aubergine with cooked tomato and onion.',
        'Finish with cumin and coriander.',
      ],
      prepMinutes: 40,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'methi-malai-paneer',
      name: 'Methi Malai Paneer',
      description: 'Paneer with fenugreek leaves in a mild sauce.',
      type: DinnerType.vegetarian,
      ingredients: ['Paneer', 'Fenugreek leaves', 'Cream', 'Milk', 'Cumin'],
      instructions: [
        'Saute fenugreek leaves with cumin.',
        'Add milk and cream to make a gentle sauce.',
        'Fold in paneer cubes and warm through.',
      ],
      prepMinutes: 30,
      servings: 4,
      allergens: [Allergen.milk],
    ),
    DinnerRecipe(
      id: 'vegetable-korma',
      name: 'Vegetable Korma',
      description: 'Mixed vegetables in a mild, creamy sauce.',
      type: DinnerType.vegetarian,
      ingredients: ['Vegetables', 'Cashews', 'Milk', 'Cumin', 'Coriander'],
      instructions: [
        'Blend cashews with milk into a smooth paste.',
        'Cook vegetables with cumin until tender.',
        'Add the cashew sauce and simmer gently.',
      ],
      prepMinutes: 40,
      servings: 4,
      allergens: [Allergen.milk, Allergen.treeNut],
    ),
    DinnerRecipe(
      id: 'chicken-curry',
      name: 'Mild Chicken Curry',
      description: 'Tender chicken in a gentle tomato gravy.',
      type: DinnerType.nonVegetarian,
      ingredients: ['Chicken', 'Tomato', 'Onion', 'Cumin', 'Coriander'],
      instructions: [
        'Cook chicken pieces with onion and cumin.',
        'Add tomato and a little water.',
        'Simmer until the chicken is fully cooked and tender.',
      ],
      prepMinutes: 45,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'chicken-rice-bowl',
      name: 'Chicken Rice Bowl',
      description: 'A balanced bowl of rice, chicken and vegetables.',
      type: DinnerType.nonVegetarian,
      ingredients: ['Chicken', 'Rice', 'Carrot', 'Peas', 'Cumin'],
      instructions: [
        'Cook chicken with cumin until fully cooked.',
        'Steam rice and vegetables separately.',
        'Layer rice, chicken and vegetables in a bowl.',
      ],
      prepMinutes: 40,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'fish-curry',
      name: 'Mild Fish Curry',
      description: 'Fish simmered gently in a tomato-coconut gravy.',
      type: DinnerType.nonVegetarian,
      ingredients: [
        'White fish',
        'Tomato',
        'Coconut milk',
        'Cumin',
        'Coriander',
      ],
      instructions: [
        'Prepare a mild tomato and cumin sauce.',
        'Add coconut milk and bring to a gentle simmer.',
        'Add fish pieces and cook until opaque and tender.',
      ],
      prepMinutes: 30,
      servings: 4,
      allergens: [Allergen.fish],
    ),
    DinnerRecipe(
      id: 'fish-rice',
      name: 'Fish with Vegetable Rice',
      description: 'Lightly cooked fish served with vegetable rice.',
      type: DinnerType.nonVegetarian,
      ingredients: ['White fish', 'Rice', 'Peas', 'Carrot', 'Lemon'],
      instructions: [
        'Cook rice with peas and carrot.',
        'Season fish lightly and cook until opaque.',
        'Serve the fish with vegetable rice and lemon.',
      ],
      prepMinutes: 35,
      servings: 4,
      allergens: [Allergen.fish],
    ),
    DinnerRecipe(
      id: 'egg-curry',
      name: 'Egg Curry',
      description: 'Boiled eggs in a mild tomato gravy.',
      type: DinnerType.nonVegetarian,
      ingredients: ['Eggs', 'Tomato', 'Onion', 'Cumin', 'Coriander'],
      instructions: [
        'Boil eggs and peel them.',
        'Cook tomato, onion and cumin into a mild gravy.',
        'Add halved eggs and simmer gently.',
      ],
      prepMinutes: 30,
      servings: 4,
      allergens: [Allergen.egg],
    ),
    DinnerRecipe(
      id: 'chicken-kebab-rice',
      name: 'Chicken Kebab with Rice',
      description: 'Mild chicken kebabs served with soft rice.',
      type: DinnerType.nonVegetarian,
      ingredients: ['Minced chicken', 'Yogurt', 'Rice', 'Cumin', 'Coriander'],
      instructions: [
        'Mix minced chicken with yogurt, cumin and coriander.',
        'Shape small kebabs and cook thoroughly.',
        'Serve with soft rice and cucumber.',
      ],
      prepMinutes: 35,
      servings: 4,
      allergens: [Allergen.milk],
    ),
    DinnerRecipe(
      id: 'mutton-stew',
      name: 'Mild Mutton Stew',
      description: 'Tender mutton cooked with vegetables.',
      type: DinnerType.nonVegetarian,
      ingredients: ['Mutton', 'Potato', 'Carrot', 'Cumin', 'Coriander'],
      instructions: [
        'Brown mutton pieces with cumin.',
        'Add chopped vegetables and water.',
        'Cook until the mutton is completely tender.',
      ],
      prepMinutes: 60,
      servings: 5,
    ),
    DinnerRecipe(
      id: 'chicken-dal-soup',
      name: 'Chicken Dal Soup',
      description: 'A light soup with chicken, dal and vegetables.',
      type: DinnerType.nonVegetarian,
      ingredients: ['Chicken', 'Moong dal', 'Carrot', 'Spinach', 'Cumin'],
      instructions: [
        'Cook moong dal with cumin until soft.',
        'Add diced chicken and chopped vegetables.',
        'Simmer until the chicken is fully cooked.',
      ],
      prepMinutes: 45,
      servings: 4,
    ),
    DinnerRecipe(
      id: 'fish-kebab',
      name: 'Fish Kebab',
      description: 'Soft fish kebabs with herbs and lemon.',
      type: DinnerType.nonVegetarian,
      ingredients: ['White fish', 'Potato', 'Coriander', 'Lemon', 'Cumin'],
      instructions: [
        'Cook fish and potato until tender.',
        'Mash with coriander, lemon and cumin.',
        'Shape small kebabs and cook until golden.',
      ],
      prepMinutes: 35,
      servings: 4,
      allergens: [Allergen.fish],
    ),
  ];

  List<DinnerRecipe> byType(DinnerType type) {
    return recipes.where((recipe) => recipe.type == type).toList();
  }

  List<DinnerRecipe> withAllergen(Allergen allergen) {
    return recipes
        .where((recipe) => recipe.allergens.contains(allergen))
        .toList();
  }

  DinnerRecipe? findById(String id) {
    for (final recipe in recipes) {
      if (recipe.id == id) {
        return recipe;
      }
    }
    return null;
  }
}
