import '../models/breakfast_recipe.dart';

class IndianBreakfastDatabase {
  const IndianBreakfastDatabase();

  static const recipes = <BreakfastRecipe>[
    BreakfastRecipe(
      id: 'rava-idli',
      name: 'Rava Idli',
      description: 'Soft steamed semolina cakes with vegetables.',
      ingredients: ['Semolina', 'Curd', 'Carrot', 'Peas', 'Eno fruit salt'],
      instructions: [
        'Mix semolina, curd and a little water; rest for 10 minutes.',
        'Fold in grated carrot, peas and fruit salt.',
        'Pour into greased idli moulds and steam for 12 minutes.',
      ],
      prepMinutes: 25,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'idli-sambar',
      name: 'Idli with Sambar',
      description: 'Steamed rice-lentil cakes with a vegetable lentil stew.',
      ingredients: [
        'Idli batter',
        'Toor dal',
        'Mixed vegetables',
        'Sambar powder',
      ],
      instructions: [
        'Steam the idli batter in greased moulds until firm.',
        'Cook dal and vegetables with sambar powder.',
        'Serve warm idlis with the lightly seasoned sambar.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'moong-dosa',
      name: 'Moong Dosa',
      description: 'A crisp savoury dosa made with soaked split mung beans.',
      ingredients: ['Split mung beans', 'Rice', 'Ginger', 'Cumin', 'Oil'],
      instructions: [
        'Soak mung beans and rice for 4 hours, then grind smoothly.',
        'Add ginger, cumin and salt; spread thinly on a hot pan.',
        'Cook until crisp and golden, then fold and serve.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'masala-dosa',
      name: 'Masala Dosa',
      description: 'A crisp fermented dosa filled with spiced potato.',
      ingredients: ['Dosa batter', 'Potatoes', 'Onion', 'Peas', 'Turmeric'],
      instructions: [
        'Cook potatoes with onion, peas and turmeric.',
        'Spread dosa batter thinly on a hot tawa.',
        'Add potato filling, fold the dosa and serve hot.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'vegetable-upma',
      name: 'Vegetable Upma',
      description: 'A savoury semolina porridge with colourful vegetables.',
      ingredients: ['Semolina', 'Carrot', 'Peas', 'Beans', 'Curry leaves'],
      instructions: [
        'Dry-roast semolina until aromatic and set aside.',
        'Temper curry leaves and cook chopped vegetables.',
        'Add water, then whisk in semolina and cook until fluffy.',
      ],
      prepMinutes: 20,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'oats-upma',
      name: 'Oats Upma',
      description: 'A fibre-rich savoury oats breakfast.',
      ingredients: ['Rolled oats', 'Onion', 'Carrot', 'Peas', 'Curry leaves'],
      instructions: [
        'Dry-roast oats and keep aside.',
        'Temper curry leaves and cook onion and vegetables.',
        'Add water and oats, then cook until tender.',
      ],
      prepMinutes: 15,
      servings: 2,
    ),
    BreakfastRecipe(
      id: 'apple-oats-bowl',
      name: 'Apple Oats Bowl',
      description: 'Warm oats with grated apple and cinnamon.',
      ingredients: ['Rolled oats', 'Apple', 'Milk', 'Cinnamon', 'Walnuts'],
      instructions: [
        'Cook oats with milk and a little water.',
        'Stir in grated apple and cinnamon.',
        'Finish with chopped walnuts and serve warm.',
      ],
      prepMinutes: 10,
      servings: 2,
    ),
    BreakfastRecipe(
      id: 'banana-oats-bowl',
      name: 'Banana Oats Bowl',
      description: 'Creamy oats topped with banana and seeds.',
      ingredients: ['Rolled oats', 'Banana', 'Milk', 'Chia seeds', 'Cardamom'],
      instructions: [
        'Cook oats with milk until creamy.',
        'Mash half the banana into the oats.',
        'Top with sliced banana, chia seeds and cardamom.',
      ],
      prepMinutes: 10,
      servings: 2,
    ),
    BreakfastRecipe(
      id: 'tropical-fruit-bowl',
      name: 'Tropical Fruit Bowl',
      description: 'A colourful bowl of fresh fruit and yogurt.',
      ingredients: ['Banana', 'Papaya', 'Mango', 'Yogurt', 'Pomegranate'],
      instructions: [
        'Cut the fruits into small, child-safe pieces.',
        'Arrange them in a bowl and add yogurt.',
        'Finish with pomegranate seeds and serve chilled.',
      ],
      prepMinutes: 10,
      servings: 2,
    ),
    BreakfastRecipe(
      id: 'fruit-nuts-bowl',
      name: 'Fruit and Nut Bowl',
      description: 'Fresh fruit with yogurt and finely chopped nuts.',
      ingredients: ['Apple', 'Banana', 'Yogurt', 'Almonds', 'Raisins'],
      instructions: [
        'Chop fruit into small pieces.',
        'Mix with yogurt and raisins.',
        'Add finely chopped nuts only when age-appropriate.',
      ],
      prepMinutes: 8,
      servings: 2,
    ),
    BreakfastRecipe(
      id: 'poha',
      name: 'Vegetable Poha',
      description: 'Light flattened rice with vegetables and peanuts.',
      ingredients: ['Flattened rice', 'Peas', 'Carrot', 'Peanuts', 'Lemon'],
      instructions: [
        'Rinse poha gently and drain.',
        'Cook vegetables and tempered spices.',
        'Fold in poha, lemon juice and finely chopped peanuts.',
      ],
      prepMinutes: 20,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'sabudana-khichdi',
      name: 'Sabudana Khichdi',
      description: 'Soft tapioca pearls with potato and peanuts.',
      ingredients: ['Sabudana', 'Potato', 'Peanuts', 'Cumin', 'Curry leaves'],
      instructions: [
        'Soak sabudana until tender, then drain well.',
        'Cook potato with cumin and curry leaves.',
        'Add sabudana and peanuts; cook gently until translucent.',
      ],
      prepMinutes: 30,
      servings: 3,
    ),
    BreakfastRecipe(
      id: 'besan-chilla',
      name: 'Besan Chilla',
      description: 'A savoury gram-flour pancake with vegetables.',
      ingredients: ['Besan', 'Carrot', 'Spinach', 'Onion', 'Ajwain'],
      instructions: [
        'Whisk besan with water, ajwain and salt.',
        'Fold in grated carrot, spinach and onion.',
        'Cook small pancakes on a lightly oiled tawa.',
      ],
      prepMinutes: 20,
      servings: 3,
    ),
    BreakfastRecipe(
      id: 'moong-chilla',
      name: 'Moong Dal Chilla',
      description: 'Protein-rich mung dal pancakes.',
      ingredients: ['Soaked moong dal', 'Ginger', 'Cumin', 'Spinach', 'Oil'],
      instructions: [
        'Blend soaked moong dal with ginger and cumin.',
        'Add finely chopped spinach to the batter.',
        'Cook thin pancakes on a hot tawa until golden.',
      ],
      prepMinutes: 25,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'vegetable-paratha',
      name: 'Vegetable Paratha',
      description: 'Wholewheat flatbread stuffed with vegetables.',
      ingredients: ['Wholewheat flour', 'Carrot', 'Spinach', 'Potato', 'Cumin'],
      instructions: [
        'Prepare a soft wholewheat dough.',
        'Mix finely cooked vegetables with cumin.',
        'Stuff, roll gently and cook on a tawa with little oil.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'paneer-paratha',
      name: 'Paneer Paratha',
      description: 'A wholesome flatbread stuffed with paneer.',
      ingredients: ['Wholewheat flour', 'Paneer', 'Coriander', 'Cumin', 'Oil'],
      instructions: [
        'Mix crumbled paneer with coriander and cumin.',
        'Fill the dough and roll gently.',
        'Cook on a tawa until golden on both sides.',
      ],
      prepMinutes: 35,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'ragi-dosa',
      name: 'Ragi Dosa',
      description: 'A millet dosa with a mild earthy flavour.',
      ingredients: ['Ragi flour', 'Rice flour', 'Curd', 'Cumin', 'Water'],
      instructions: [
        'Whisk ragi flour, rice flour, curd and water.',
        'Rest for 15 minutes and add cumin.',
        'Cook thin dosas on a hot tawa until crisp.',
      ],
      prepMinutes: 25,
      servings: 3,
    ),
    BreakfastRecipe(
      id: 'ragi-porridge',
      name: 'Ragi Porridge',
      description: 'A warm millet porridge with fruit.',
      ingredients: ['Ragi flour', 'Milk', 'Banana', 'Cardamom', 'Jaggery'],
      instructions: [
        'Whisk ragi flour with cold milk to avoid lumps.',
        'Cook gently while stirring until thick.',
        'Add mashed banana and cardamom, then serve warm.',
      ],
      prepMinutes: 15,
      servings: 2,
    ),
    BreakfastRecipe(
      id: 'methi-thepla',
      name: 'Methi Thepla',
      description: 'Soft wholewheat flatbreads with fenugreek leaves.',
      ingredients: [
        'Wholewheat flour',
        'Fenugreek leaves',
        'Curd',
        'Cumin',
        'Oil',
      ],
      instructions: [
        'Mix flour, chopped methi, curd and cumin.',
        'Knead a soft dough and rest for 10 minutes.',
        'Roll and cook thin theplas on a tawa.',
      ],
      prepMinutes: 30,
      servings: 4,
    ),
    BreakfastRecipe(
      id: 'dahi-poha',
      name: 'Dahi Poha',
      description: 'Soft flattened rice mixed with yogurt and fruit.',
      ingredients: ['Flattened rice', 'Curd', 'Banana', 'Pomegranate', 'Cumin'],
      instructions: [
        'Rinse poha and drain well.',
        'Mix with curd and a little cumin.',
        'Top with banana and pomegranate before serving.',
      ],
      prepMinutes: 12,
      servings: 2,
    ),
    BreakfastRecipe(
      id: 'egg-bread-toast',
      name: 'Egg and Vegetable Toast',
      description: 'Soft egg toast with finely grated vegetables.',
      ingredients: ['Egg', 'Wholewheat bread', 'Carrot', 'Spinach', 'Milk'],
      instructions: [
        'Whisk egg with milk and finely grated vegetables.',
        'Dip bread slices in the mixture.',
        'Cook on a lightly oiled pan until set and golden.',
      ],
      prepMinutes: 15,
      servings: 2,
    ),
    BreakfastRecipe(
      id: 'dalia-porridge',
      name: 'Dalia Porridge',
      description: 'A comforting broken-wheat porridge with fruit.',
      ingredients: ['Broken wheat', 'Milk', 'Apple', 'Cardamom', 'Jaggery'],
      instructions: [
        'Dry-roast dalia until fragrant.',
        'Cook with milk and water until soft.',
        'Add grated apple and cardamom before serving.',
      ],
      prepMinutes: 25,
      servings: 3,
    ),
  ];

  List<BreakfastRecipe> findByName(String query) {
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

  BreakfastRecipe? findById(String id) {
    for (final recipe in recipes) {
      if (recipe.id == id) {
        return recipe;
      }
    }
    return null;
  }
}
