import 'dart:io';

import 'package:flutter/material.dart';

import '../../data/models/child_profile.dart';
import '../../data/models/meal.dart';
import '../../core/widgets/balanced_food_plate.dart';
import '../../data/repositories/child_profile_repository.dart';
import '../../data/repositories/nutrition_estimator.dart';
import '../meal_plan/meal_plan_controller.dart';
import '../nutrition/nutrition_dashboard.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    required this.controller,
    required this.profileRepository,
    this.profileId,
    super.key,
  });

  final MealPlanController controller;
  final ChildProfileRepository profileRepository;
  final int? profileId;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  ChildProfile? _profile;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final profiles = await widget.profileRepository.loadProfiles();
      if (mounted) {
        setState(() {
          if (widget.profileId == null) {
            _profile = profiles.isEmpty ? null : profiles.first;
          } else {
            final matches = profiles
                .where((profile) => profile.id == widget.profileId)
                .toList();
            _profile = matches.isEmpty ? null : matches.first;
          }
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final today = Meal.normalizeDate(DateTime.now());
    final meals = widget.controller.mealsForDate(today);
    final summary = NutritionSummary.fromMeals(meals);
    final nutrition = const NutritionEstimator().estimateMeals(meals);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
      children: [
        _ChildHeader(profile: _profile),
        const SizedBox(height: 18),
        Text('Today’s meals', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        if (meals.isEmpty)
          const _EmptyDashboardCard(
            icon: Icons.restaurant_outlined,
            title: 'No meals planned yet',
            description: 'Open Meals to add today’s first meal.',
          )
        else
          ...meals
              .take(3)
              .map(
                (meal) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.secondaryContainer,
                      child: Icon(meal.type.icon),
                    ),
                    title: Text(meal.title),
                    subtitle: Text(
                      '${meal.type.label} • ${meal.prepMinutes} min',
                    ),
                    trailing: Icon(
                      meal.isDone
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: meal.isDone
                          ? Theme.of(context).colorScheme.primary
                          : null,
                    ),
                  ),
                ),
              ),
        const SizedBox(height: 20),
        Text(
          'Nutrition summary',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _SummaryCard(
                value: '${summary.meals}',
                label: 'Meals',
                icon: Icons.restaurant,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SummaryCard(
                value: '${summary.completed}',
                label: 'Completed',
                icon: Icons.check_circle_outline,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SummaryCard(
                value: '${summary.produce}',
                label: 'Produce',
                icon: Icons.eco_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        NutritionDashboard(nutrition: nutrition),
        const SizedBox(height: 20),
        Text(
          'Balanced food plate',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 10),
        const Card(
          child: Padding(
            padding: EdgeInsets.all(18),
            child: BalancedFoodPlate(),
          ),
        ),
        const SizedBox(height: 20),
        Text('Healthy tips', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        const _TipCard(
          icon: Icons.palette_outlined,
          title: 'Add a rainbow',
          description:
              'Offer several colours of fruit and vegetables across the week.',
        ),
        const SizedBox(height: 10),
        const _TipCard(
          icon: Icons.water_drop_outlined,
          title: 'Keep water nearby',
          description:
              'Regular water offers a simple, everyday hydration choice.',
        ),
      ],
    );
  }
}

class _ChildHeader extends StatelessWidget {
  const _ChildHeader({required this.profile});

  final ChildProfile? profile;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: scheme.surface,
            backgroundImage: profile?.imagePath == null
                ? null
                : FileImage(File(profile!.imagePath!)),
            child: profile?.imagePath == null
                ? Text(
                    profile == null
                        ? '?'
                        : profile!.name.characters.first.toUpperCase(),
                    style: Theme.of(context).textTheme.headlineSmall,
                  )
                : null,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile == null
                      ? 'Welcome, parent!'
                      : 'Hello, ${profile!.name}!',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  profile == null
                      ? 'Add a child profile to personalize your dashboard.'
                      : '${profile!.age} years • ${profile!.dietaryPreferences.isEmpty ? 'Balanced meals' : profile!.dietaryPreferences.join(', ')}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 6),
            Text(value, style: Theme.of(context).textTheme.titleLarge),
            Text(label, style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.secondary),
        title: Text(title),
        subtitle: Text(description),
      ),
    );
  }
}

class _EmptyDashboardCard extends StatelessWidget {
  const _EmptyDashboardCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(icon, size: 36),
            const SizedBox(height: 8),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(description, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class NutritionSummary {
  const NutritionSummary({
    required this.meals,
    required this.completed,
    required this.produce,
  });

  final int meals;
  final int completed;
  final int produce;

  factory NutritionSummary.fromMeals(List<Meal> meals) {
    const produceWords = [
      'apple',
      'banana',
      'berry',
      'carrot',
      'cucumber',
      'peas',
      'sweetcorn',
      'spinach',
      'melon',
      'vegetable',
      'fruit',
    ];
    final produce = meals
        .expand((meal) => meal.ingredients)
        .where(
          (ingredient) => produceWords.any(
            (word) => ingredient.toLowerCase().contains(word),
          ),
        )
        .length;

    return NutritionSummary(
      meals: meals.length,
      completed: meals.where((meal) => meal.isDone).length,
      produce: produce,
    );
  }
}
