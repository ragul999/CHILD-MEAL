import '../models/lunch_recipe.dart';

class IndianLunchDatabase {
  const IndianLunchDatabase();

  static const recipes = <LunchRecipe>[
    LunchRecipe(
      id: 'vegetable-rice',
      name: 'Vegetable Rice',
      description: 'A colourful one-pot rice with mixed vegetables.',
      ingredients: ['Rice', 'Carrot', 'Beans', 'Peas', 'Cumin'],
      instructions: [
        'Rinse rice and soak for 10 minutes.',
        'Saute cumin and chopped vegetables.',
        'Add rice and water, then cook until tender.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    LunchRecipe(
      id: 'lemon-rice',
      name: 'Lemon Rice',
      description: 'A bright rice dish with lemon and curry leaves.',
      ingredients: [
        'Cooked rice',
        'Lemon',
        'Peanuts',
        'Curry leaves',
        'Turmeric',
      ],
      instructions: [
        'Temper peanuts, curry leaves and turmeric.',
        'Fold in cooled cooked rice.',
        'Add lemon juice and mix gently.',
      ],
      prepMinutes: 20,
      servings: 3,
    ),
    LunchRecipe(
      id: 'tomato-rice',
      name: 'Tomato Rice',
      description: 'A mild rice dish cooked with tomatoes.',
      ingredients: ['Rice', 'Tomatoes', 'Peas', 'Cumin', 'Coriander'],
      instructions: [
        'Cook tomatoes with cumin until soft.',
        'Add rinsed rice and peas.',
        'Add water and cook until the rice is tender.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    LunchRecipe(
      id: 'dal-rice',
      name: 'Dal Rice',
      description: 'Comforting lentils and rice in one bowl.',
      ingredients: ['Rice', 'Toor dal', 'Turmeric', 'Cumin', 'Spinach'],
      instructions: [
        'Cook rice and dal until soft.',
        'Temper cumin and turmeric, then add spinach.',
        'Combine the dal and rice and serve warm.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    LunchRecipe(
      id: 'toor-dal',
      name: 'Toor Dal',
      description: 'A gentle yellow lentil curry for rice or chapati.',
      ingredients: ['Toor dal', 'Tomato', 'Turmeric', 'Cumin', 'Coriander'],
      instructions: [
        'Pressure-cook toor dal with turmeric.',
        'Cook tomato and cumin in a small pan.',
        'Add the tempering to dal and garnish with coriander.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    LunchRecipe(
      id: 'masoor-dal',
      name: 'Masoor Dal',
      description: 'A quick red lentil curry with mild spices.',
      ingredients: ['Masoor dal', 'Tomato', 'Onion', 'Turmeric', 'Cumin'],
      instructions: [
        'Rinse masoor dal and cook until soft.',
        'Saute onion, tomato and cumin.',
        'Stir the masoor dal into the sauce and simmer.',
      ],
      prepMinutes: 25,
      servings: 4,
    ),
    LunchRecipe(
      id: 'dal-tadka',
      name: 'Dal Tadka',
      description: 'Mixed lentils finished with a fragrant tempering.',
      ingredients: ['Toor dal', 'Moong dal', 'Garlic', 'Cumin', 'Coriander'],
      instructions: [
        'Cook both dals with turmeric until soft.',
        'Temper cumin and garlic in a little oil.',
        'Pour the tempering over the dal and garnish.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    LunchRecipe(
      id: 'vegetable-khichdi',
      name: 'Vegetable Khichdi',
      description: 'A soft, nourishing rice and dal porridge with vegetables.',
      ingredients: ['Rice', 'Moong dal', 'Carrot', 'Peas', 'Cumin'],
      instructions: [
        'Rinse rice and moong dal together.',
        'Saute cumin and chopped vegetables.',
        'Add rice, dal and water; cook until soft and creamy.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    LunchRecipe(
      id: 'moong-khichdi',
      name: 'Moong Khichdi',
      description: 'A simple one-pot rice and mung dal meal.',
      ingredients: ['Rice', 'Moong dal', 'Turmeric', 'Cumin', 'Ghee'],
      instructions: [
        'Rinse rice and moong dal.',
        'Temper cumin in a little ghee.',
        'Add rice, dal, turmeric and water; cook until tender.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    LunchRecipe(
      id: 'chapati-sabzi',
      name: 'Chapati with Vegetable Sabzi',
      description: 'Wholewheat chapati with a mild vegetable curry.',
      ingredients: ['Wholewheat flour', 'Carrot', 'Beans', 'Peas', 'Tomato'],
      instructions: [
        'Knead wholewheat flour into a soft dough.',
        'Cook vegetables with tomato and mild spices.',
        'Roll and cook chapatis, then serve with sabzi.',
      ],
      prepMinutes: 40,
      servings: 4,
    ),
    LunchRecipe(
      id: 'chapati-dal',
      name: 'Chapati with Dal',
      description: 'Soft wholewheat chapatis with gentle lentil curry.',
      ingredients: [
        'Wholewheat flour',
        'Toor dal',
        'Turmeric',
        'Cumin',
        'Coriander',
      ],
      instructions: [
        'Cook toor dal with turmeric until soft.',
        'Temper cumin and stir into the dal.',
        'Prepare chapatis and serve with the dal.',
      ],
      prepMinutes: 40,
      servings: 4,
    ),
    LunchRecipe(
      id: 'curd-rice',
      name: 'Curd Rice',
      description: 'Cooling rice mixed with yogurt and gentle seasonings.',
      ingredients: ['Cooked rice', 'Curd', 'Milk', 'Cumin', 'Curry leaves'],
      instructions: [
        'Mash cooked rice slightly while warm.',
        'Mix in curd and milk until creamy.',
        'Top with a mild cumin and curry leaf tempering.',
      ],
      prepMinutes: 15,
      servings: 3,
    ),
    LunchRecipe(
      id: 'vegetable-curd-rice',
      name: 'Vegetable Curd Rice',
      description: 'Curd rice with grated carrot and cucumber.',
      ingredients: ['Cooked rice', 'Curd', 'Carrot', 'Cucumber', 'Cumin'],
      instructions: [
        'Mix soft cooked rice with curd.',
        'Fold in finely grated carrot and cucumber.',
        'Add a light cumin tempering and serve chilled.',
      ],
      prepMinutes: 15,
      servings: 3,
    ),
    LunchRecipe(
      id: 'rajma-rice',
      name: 'Rajma Rice',
      description: 'Kidney bean curry served with steamed rice.',
      ingredients: ['Rajma', 'Rice', 'Tomato', 'Onion', 'Cumin'],
      instructions: [
        'Cook soaked rajma until very soft.',
        'Prepare a mild tomato-onion gravy.',
        'Add rajma and simmer, then serve with rice.',
      ],
      prepMinutes: 45,
      servings: 4,
    ),
    LunchRecipe(
      id: 'chole-rice',
      name: 'Chole Rice',
      description: 'A mild chickpea curry with steamed rice.',
      ingredients: ['Chickpeas', 'Rice', 'Tomato', 'Cumin', 'Coriander'],
      instructions: [
        'Cook chickpeas until tender.',
        'Prepare a mild tomato and cumin gravy.',
        'Add chickpeas, simmer and serve with rice.',
      ],
      prepMinutes: 40,
      servings: 4,
    ),
    LunchRecipe(
      id: 'palak-rice',
      name: 'Palak Rice',
      description: 'Fragrant rice cooked with spinach puree.',
      ingredients: ['Rice', 'Spinach', 'Peas', 'Cumin', 'Ginger'],
      instructions: [
        'Blend washed spinach with a little water.',
        'Saute cumin and ginger, then add spinach puree.',
        'Add rice and peas; cook until tender.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    LunchRecipe(
      id: 'paneer-rice-bowl',
      name: 'Paneer Rice Bowl',
      description: 'A balanced bowl of rice, paneer and vegetables.',
      ingredients: ['Rice', 'Paneer', 'Carrot', 'Peas', 'Coriander'],
      instructions: [
        'Cook rice and keep it warm.',
        'Saute paneer cubes with finely chopped vegetables.',
        'Layer rice and paneer vegetables in a bowl.',
      ],
      prepMinutes: 25,
      servings: 3,
    ),
    LunchRecipe(
      id: 'mixed-dal',
      name: 'Mixed Dal',
      description: 'A balanced blend of several lentils.',
      ingredients: ['Toor dal', 'Moong dal', 'Masoor dal', 'Tomato', 'Cumin'],
      instructions: [
        'Rinse all dals and cook with turmeric.',
        'Prepare a mild tomato and cumin tempering.',
        'Combine and simmer until creamy.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    LunchRecipe(
      id: 'spinach-dal',
      name: 'Spinach Dal',
      description: 'Lentils cooked with finely chopped spinach.',
      ingredients: ['Moong dal', 'Spinach', 'Tomato', 'Cumin', 'Turmeric'],
      instructions: [
        'Cook moong dal with turmeric.',
        'Saute spinach and tomato with cumin.',
        'Stir the spinach mixture into the dal and simmer.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    LunchRecipe(
      id: 'sweet-potato-rice',
      name: 'Sweet Potato Rice',
      description: 'Soft rice with naturally sweet potatoes.',
      ingredients: ['Rice', 'Sweet potato', 'Peas', 'Cumin', 'Coriander'],
      instructions: [
        'Cook sweet potato cubes until just tender.',
        'Saute cumin and peas, then add the sweet potato.',
        'Fold in cooked rice and garnish with coriander.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    LunchRecipe(
      id: 'carrot-pea-rice',
      name: 'Carrot and Pea Rice',
      description: 'A simple rice with two familiar vegetables.',
      ingredients: ['Rice', 'Carrot', 'Peas', 'Cumin', 'Ghee'],
      instructions: [
        'Temper cumin in a little ghee.',
        'Cook finely chopped carrot and peas.',
        'Add cooked rice and mix gently.',
      ],
      prepMinutes: 25,
      servings: 4,
    ),
    LunchRecipe(
      id: 'dal-chapati-wrap',
      name: 'Dal Chapati Wrap',
      description: 'Soft chapati rolled around mild dal and vegetables.',
      ingredients: ['Chapati', 'Toor dal', 'Carrot', 'Spinach', 'Curd'],
      instructions: [
        'Cook toor dal until thick and creamy.',
        'Saute finely chopped carrot and spinach.',
        'Spread dal on a chapati, add vegetables and roll.',
      ],
      prepMinutes: 35,
      servings: 3,
    ),
  ];

  List<LunchRecipe> findByName(String query) {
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

  LunchRecipe? findById(String id) {
    for (final recipe in recipes) {
      if (recipe.id == id) {
        return recipe;
      }
    }
    return null;
  }
}
