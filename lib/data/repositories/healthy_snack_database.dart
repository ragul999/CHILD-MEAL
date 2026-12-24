import '../models/snack_recipe.dart';

class HealthySnackDatabase {
  const HealthySnackDatabase();

  static const recipes = <SnackRecipe>[
    SnackRecipe(
      id: 'apple-banana-fruit-cup',
      name: 'Apple Banana Fruit Cup',
      description: 'A simple fruit cup with soft, child-safe pieces.',
      ingredients: ['Apple', 'Banana', 'Lemon juice'],
      instructions: [
        'Wash and peel the fruit.',
        'Cut into small, soft pieces.',
        'Mix with a little lemon juice and serve.',
      ],
      prepMinutes: 5,
      servings: 2,
    ),
    SnackRecipe(
      id: 'papaya-yogurt-cup',
      name: 'Papaya Yogurt Cup',
      description: 'Fresh papaya topped with creamy yogurt.',
      ingredients: ['Papaya', 'Plain yogurt', 'Cardamom'],
      instructions: [
        'Remove papaya seeds and cut the flesh into small pieces.',
        'Spoon yogurt into a cup.',
        'Top with papaya and a pinch of cardamom.',
      ],
      prepMinutes: 5,
      servings: 2,
    ),
    SnackRecipe(
      id: 'roasted-chana',
      name: 'Roasted Chana',
      description: 'Crunchy roasted chickpeas with mild seasoning.',
      ingredients: ['Dried chickpeas', 'Oil', 'Cumin', 'Salt'],
      instructions: [
        'Soak chickpeas, drain and dry them well.',
        'Toss with a little oil, cumin and salt.',
        'Roast in a hot oven until crisp and cool completely.',
      ],
      prepMinutes: 45,
      servings: 4,
    ),
    SnackRecipe(
      id: 'spiced-roasted-chana',
      name: 'Spiced Roasted Chana',
      description: 'Roasted chickpeas with a gentle savoury spice mix.',
      ingredients: ['Dried chickpeas', 'Oil', 'Turmeric', 'Cumin', 'Pepper'],
      instructions: [
        'Soak, drain and dry chickpeas thoroughly.',
        'Toss with oil and spices.',
        'Roast until crisp, then cool before serving.',
      ],
      prepMinutes: 45,
      servings: 4,
    ),
    SnackRecipe(
      id: 'mango-yogurt-parfait',
      name: 'Mango Yogurt Parfait',
      description: 'Layers of mango puree and yogurt.',
      ingredients: ['Mango', 'Plain yogurt', 'Oats'],
      instructions: [
        'Blend mango into a smooth puree.',
        'Layer yogurt, mango and finely crushed oats.',
        'Chill briefly and serve.',
      ],
      prepMinutes: 8,
      servings: 2,
    ),
    SnackRecipe(
      id: 'banana-yogurt-dip',
      name: 'Banana Yogurt Dip',
      description: 'A smooth dip for soft fruit pieces.',
      ingredients: ['Banana', 'Plain yogurt', 'Cinnamon'],
      instructions: [
        'Mash the banana until smooth.',
        'Mix in yogurt and cinnamon.',
        'Serve with soft apple or pear pieces.',
      ],
      prepMinutes: 5,
      servings: 2,
    ),
    SnackRecipe(
      id: 'oats-energy-bites',
      name: 'Oats Energy Bites',
      description: 'No-bake oat bites with banana and nut butter.',
      ingredients: ['Rolled oats', 'Banana', 'Nut butter', 'Cinnamon'],
      instructions: [
        'Mash banana and stir in nut butter.',
        'Add oats and cinnamon; mix well.',
        'Shape into small bites and chill.',
      ],
      prepMinutes: 15,
      servings: 4,
    ),
    SnackRecipe(
      id: 'ragi-cookies',
      name: 'Ragi Cookies',
      description: 'Small millet cookies with banana sweetness.',
      ingredients: ['Ragi flour', 'Banana', 'Oats', 'Oil', 'Cardamom'],
      instructions: [
        'Mash banana and mix with ragi flour and oats.',
        'Add cardamom and a little oil; shape cookies.',
        'Bake at 180 C until firm and cool completely.',
      ],
      prepMinutes: 25,
      servings: 8,
    ),
    SnackRecipe(
      id: 'besan-chilla-bites',
      name: 'Besan Chilla Bites',
      description: 'Small gram-flour pancakes with vegetables.',
      ingredients: ['Besan', 'Carrot', 'Spinach', 'Cumin', 'Oil'],
      instructions: [
        'Mix besan, cumin and water into a smooth batter.',
        'Fold in finely grated carrot and spinach.',
        'Cook small bites on a lightly oiled pan.',
      ],
      prepMinutes: 20,
      servings: 3,
    ),
    SnackRecipe(
      id: 'vegetable-idli-bites',
      name: 'Vegetable Idli Bites',
      description: 'Mini steamed idlis packed with vegetables.',
      ingredients: ['Idli batter', 'Carrot', 'Peas', 'Coriander'],
      instructions: [
        'Mix finely grated carrot, peas and coriander into batter.',
        'Pour into mini idli moulds.',
        'Steam until firm and cool slightly.',
      ],
      prepMinutes: 20,
      servings: 4,
    ),
    SnackRecipe(
      id: 'fruit-chaat',
      name: 'Fruit Chaat',
      description: 'A colourful fruit mix with a mild citrus dressing.',
      ingredients: ['Apple', 'Banana', 'Orange', 'Pomegranate', 'Lemon'],
      instructions: [
        'Cut fruit into small pieces.',
        'Add pomegranate seeds.',
        'Toss with lemon juice and serve immediately.',
      ],
      prepMinutes: 10,
      servings: 3,
    ),
    SnackRecipe(
      id: 'pear-oats-cookies',
      name: 'Pear Oats Cookies',
      description: 'Soft baked cookies sweetened with pear.',
      ingredients: [
        'Pear',
        'Rolled oats',
        'Wholewheat flour',
        'Oil',
        'Cinnamon',
      ],
      instructions: [
        'Grate the pear and mix with oats and flour.',
        'Add oil and cinnamon; shape small cookies.',
        'Bake until golden and cool completely.',
      ],
      prepMinutes: 25,
      servings: 8,
    ),
    SnackRecipe(
      id: 'paneer-fruit-skewer',
      name: 'Paneer Fruit Skewer',
      description: 'Soft paneer and fruit pieces for older children.',
      ingredients: ['Paneer', 'Apple', 'Melon', 'Grapes'],
      instructions: [
        'Cut paneer and fruit into safe, manageable pieces.',
        'Thread onto age-appropriate blunt skewers or serve in a bowl.',
        'Chill until ready to eat.',
      ],
      prepMinutes: 10,
      servings: 2,
    ),
    SnackRecipe(
      id: 'sweet-potato-chips',
      name: 'Baked Sweet Potato Chips',
      description: 'Thin baked sweet potato slices with a mild seasoning.',
      ingredients: ['Sweet potato', 'Oil', 'Cumin'],
      instructions: [
        'Slice sweet potato very thinly.',
        'Toss with a little oil and cumin.',
        'Bake until crisp and cool completely.',
      ],
      prepMinutes: 30,
      servings: 3,
    ),
    SnackRecipe(
      id: 'vegetable-cutlet',
      name: 'Vegetable Cutlet',
      description: 'Soft baked vegetable patties.',
      ingredients: ['Potato', 'Carrot', 'Peas', 'Oats', 'Cumin'],
      instructions: [
        'Mash cooked potato and vegetables.',
        'Add oats and cumin; shape small patties.',
        'Bake or shallow-cook until firm and golden.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    SnackRecipe(
      id: 'yogurt-fruit-frozen-bites',
      name: 'Yogurt Fruit Frozen Bites',
      description: 'Small frozen yogurt and fruit portions.',
      ingredients: ['Plain yogurt', 'Mango', 'Banana'],
      instructions: [
        'Blend yogurt with mango and banana.',
        'Pour into small silicone moulds.',
        'Freeze until firm and serve under supervision.',
      ],
      prepMinutes: 10,
      servings: 6,
    ),
    SnackRecipe(
      id: 'poha-cutlet',
      name: 'Poha Cutlet',
      description: 'Soft flattened-rice patties with vegetables.',
      ingredients: ['Flattened rice', 'Potato', 'Peas', 'Cumin', 'Coriander'],
      instructions: [
        'Soften poha and mash with cooked potato.',
        'Add peas, cumin and coriander.',
        'Shape patties and cook until golden.',
      ],
      prepMinutes: 25,
      servings: 4,
    ),
    SnackRecipe(
      id: 'cucumber-yogurt-dip',
      name: 'Cucumber Yogurt Dip',
      description: 'A cooling yogurt dip for soft vegetable sticks.',
      ingredients: ['Cucumber', 'Plain yogurt', 'Cumin', 'Coriander'],
      instructions: [
        'Grate cucumber and squeeze out excess water.',
        'Mix with yogurt, cumin and coriander.',
        'Chill and serve with soft vegetable sticks.',
      ],
      prepMinutes: 8,
      servings: 2,
    ),
    SnackRecipe(
      id: 'banana-pancake',
      name: 'Mini Banana Pancake',
      description: 'Small soft pancakes made with banana and oats.',
      ingredients: ['Banana', 'Egg', 'Rolled oats', 'Cinnamon'],
      instructions: [
        'Blend banana, egg, oats and cinnamon.',
        'Cook small pancakes on a lightly oiled pan.',
        'Cool slightly and serve in small pieces.',
      ],
      prepMinutes: 15,
      servings: 3,
    ),
    SnackRecipe(
      id: 'apple-oats-muffin',
      name: 'Apple Oats Muffin',
      description: 'Soft wholegrain muffins with grated apple.',
      ingredients: [
        'Apple',
        'Rolled oats',
        'Wholewheat flour',
        'Egg',
        'Cinnamon',
      ],
      instructions: [
        'Mix grated apple, oats, flour, egg and cinnamon.',
        'Divide into mini muffin cases.',
        'Bake until firm and cool completely.',
      ],
      prepMinutes: 30,
      servings: 8,
    ),
    SnackRecipe(
      id: 'sprout-bhel',
      name: 'Sprout Bhel',
      description: 'A fresh, mild sprout snack with cucumber.',
      ingredients: [
        'Sprouted moong',
        'Cucumber',
        'Tomato',
        'Lemon',
        'Coriander',
      ],
      instructions: [
        'Steam sprouts until tender and cool.',
        'Add finely chopped cucumber and tomato.',
        'Toss with lemon juice and coriander.',
      ],
      prepMinutes: 15,
      servings: 3,
    ),
    SnackRecipe(
      id: 'fruit-oats-smoothie',
      name: 'Fruit Oats Smoothie',
      description: 'A smooth blend of fruit, oats and yogurt.',
      ingredients: ['Banana', 'Mango', 'Rolled oats', 'Yogurt', 'Milk'],
      instructions: [
        'Add fruit, oats, yogurt and milk to a blender.',
        'Blend until smooth and drinkable.',
        'Serve immediately in a cup.',
      ],
      prepMinutes: 5,
      servings: 2,
    ),
  ];

  List<SnackRecipe> findByName(String query) {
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

  List<SnackRecipe> homemadeOnly() {
    return recipes.where((recipe) => recipe.isHomemade).toList();
  }

  SnackRecipe? findById(String id) {
    for (final recipe in recipes) {
      if (recipe.id == id) {
        return recipe;
      }
    }
    return null;
  }
}
