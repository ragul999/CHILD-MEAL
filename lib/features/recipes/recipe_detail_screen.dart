import 'package:flutter/material.dart';

import '../../core/widgets/app_button.dart';
import '../../data/models/allergen.dart';
import '../../data/models/meal.dart';
import '../../data/models/recipe_detail.dart';
import '../../data/repositories/favorites_repository.dart';
import '../meal_plan/meal_plan_controller.dart';

class RecipeDetailScreen extends StatefulWidget {
  const RecipeDetailScreen({
    required this.recipe,
    required this.mealType,
    required this.controller,
    required this.favoritesRepository,
    super.key,
  });

  final RecipeDetail recipe;
  final MealType mealType;
  final MealPlanController controller;
  final FavoritesRepository favoritesRepository;

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  bool _favorite = false;

  @override
  void initState() {
    super.initState();
    _loadFavorite();
  }

  Future<void> _loadFavorite() async {
    final favorite = await widget.favoritesRepository.isFavorite(
      widget.recipe.id,
    );
    if (mounted) {
      setState(() => _favorite = favorite);
    }
  }

  Future<void> _toggleFavorite() async {
    await widget.favoritesRepository.toggle(widget.recipe.id);
    if (mounted) {
      setState(() => _favorite = !_favorite);
    }
  }

  Future<void> _addToPlanner() async {
    final meal = Meal(
      id: 'recipe-${widget.recipe.id}-${DateTime.now().microsecondsSinceEpoch}',
      title: widget.recipe.name,
      notes: widget.recipe.description,
      type: widget.mealType,
      date: Meal.normalizeDate(DateTime.now()),
      prepMinutes: widget.recipe.prepMinutes,
      ingredients: widget.recipe.ingredients,
    );
    await widget.controller.addMeal(meal);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${widget.recipe.name} added to today')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
        actions: [
          IconButton(
            tooltip: _favorite ? 'Remove from favorites' : 'Add to favorites',
            onPressed: _toggleFavorite,
            icon: Icon(
              _favorite ? Icons.favorite : Icons.favorite_border,
              color: _favorite ? scheme.secondary : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
        children: [
          _RecipeImage(imageUrl: recipe.imageUrl),
          const SizedBox(height: 18),
          Text(recipe.name, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(
            recipe.description,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _InfoChip(
                  icon: Icons.schedule_outlined,
                  label: '${recipe.prepMinutes} min',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _InfoChip(
                  icon: Icons.restaurant_outlined,
                  label: '${recipe.servings} servings',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Ingredients', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...recipe.ingredients.map(
            (ingredient) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.circle, size: 7, color: scheme.primary),
                  const SizedBox(width: 10),
                  Expanded(child: Text(ingredient)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Cooking steps', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...recipe.instructions.asMap().entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: scheme.primaryContainer,
                    child: Text('${entry.key + 1}'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(entry.value)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _NutritionCard(recipe: recipe),
          const SizedBox(height: 12),
          _AllergenCard(allergens: recipe.allergens),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
          child: AppButton(
            label: 'Add to meal planner',
            icon: Icons.calendar_month_outlined,
            onPressed: _addToPlanner,
          ),
        ),
      ),
    );
  }
}

class _RecipeImage extends StatelessWidget {
  const _RecipeImage({required this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      height: 220,
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(24),
      ),
      clipBehavior: Clip.antiAlias,
      child: imageUrl == null
          ? Icon(Icons.restaurant, size: 72, color: scheme.onPrimaryContainer)
          : Image.network(
              imageUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Icon(
                Icons.restaurant,
                size: 72,
                color: scheme.onPrimaryContainer,
              ),
            ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Icon(icon, size: 18), const SizedBox(width: 6), Text(label)],
      ),
    );
  }
}

class _NutritionCard extends StatelessWidget {
  const _NutritionCard({required this.recipe});

  final RecipeDetail recipe;

  @override
  Widget build(BuildContext context) {
    final nutrition = recipe.nutrition;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Estimated nutrition',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            const Text('Per serving • estimates may vary'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _NutritionValue(
                  '${nutrition.calories.toStringAsFixed(0)} kcal',
                  'Energy',
                ),
                _NutritionValue(
                  '${nutrition.proteinGrams.toStringAsFixed(1)} g',
                  'Protein',
                ),
                _NutritionValue(
                  '${nutrition.carbohydrateGrams.toStringAsFixed(1)} g',
                  'Carbs',
                ),
                _NutritionValue(
                  '${nutrition.fatGrams.toStringAsFixed(1)} g',
                  'Fat',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NutritionValue extends StatelessWidget {
  const _NutritionValue(this.value, this.label);

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 135,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: Theme.of(context).textTheme.titleMedium),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

class _AllergenCard extends StatelessWidget {
  const _AllergenCard({required this.allergens});

  final List<Allergen> allergens;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              allergens.isEmpty
                  ? Icons.verified_outlined
                  : Icons.warning_amber_outlined,
              color: Theme.of(context).colorScheme.secondary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Allergen information',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    allergens.isEmpty
                        ? 'No allergens listed.'
                        : 'Contains: ${allergens.map((item) => item.label).join(', ')}',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
