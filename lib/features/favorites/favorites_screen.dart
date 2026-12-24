import 'package:flutter/material.dart';

import '../../data/models/meal.dart';
import '../../data/models/recipe_detail.dart';
import '../../data/repositories/favorites_repository.dart';
import '../../data/repositories/recipe_catalog.dart';
import '../meal_plan/meal_plan_controller.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({
    required this.controller,
    required this.repository,
    super.key,
  });

  final MealPlanController controller;
  final FavoritesRepository repository;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final _catalog = const RecipeCatalog();
  final _searchController = TextEditingController();
  Set<String> _favoriteIds = {};
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final ids = await widget.repository.loadFavorites();
    if (mounted) {
      setState(() => _favoriteIds = ids);
    }
  }

  Future<void> _toggle(RecipeDetail recipe) async {
    await widget.repository.toggle(recipe.id);
    setState(() {
      if (_favoriteIds.contains(recipe.id)) {
        _favoriteIds.remove(recipe.id);
      } else {
        _favoriteIds.add(recipe.id);
      }
    });
  }

  Future<void> _addToPlan(RecipeDetail recipe) async {
    final meal = Meal(
      id: 'favorite-${recipe.id}-${DateTime.now().microsecondsSinceEpoch}',
      title: recipe.name,
      notes: recipe.description,
      type: MealType.lunch,
      date: Meal.normalizeDate(DateTime.now()),
      prepMinutes: recipe.prepMinutes,
      ingredients: recipe.ingredients,
    );
    await widget.controller.addMeal(meal);
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${recipe.name} added to today')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final recipes = _catalog.search(_query);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite recipes')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              labelText: 'Search favorite recipes',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
          const SizedBox(height: 18),
          if (recipes.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No recipes found for this search.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            ...recipes.map(
              (recipe) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(recipe.name),
                  subtitle: Text(
                    '${recipe.prepMinutes} min • ${recipe.servings} servings\n'
                    '${recipe.description}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: _favoriteIds.contains(recipe.id)
                            ? 'Remove favorite'
                            : 'Add favorite',
                        onPressed: () => _toggle(recipe),
                        icon: Icon(
                          _favoriteIds.contains(recipe.id)
                              ? Icons.favorite
                              : Icons.favorite_border,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Add to meal plan',
                        onPressed: () => _addToPlan(recipe),
                        icon: const Icon(Icons.calendar_month_outlined),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
