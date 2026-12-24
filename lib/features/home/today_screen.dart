import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/models/meal.dart';
import '../meal_plan/meal_plan_controller.dart';
import '../meal_plan/widgets/meal_card.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({required this.controller, super.key});

  final MealPlanController controller;

  @override
  Widget build(BuildContext context) {
    final today = Meal.normalizeDate(DateTime.now());
    final meals = controller.mealsForDate(today);
    final completed = meals.where((meal) => meal.isDone).length;
    final progress = meals.isEmpty ? 0.0 : completed / meals.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
      children: [
        Text(
          DateFormat.yMMMMEEEEd().format(today),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Today’s meals',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 18),
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meals.isEmpty
                            ? 'No meals planned'
                            : '$completed of ${meals.length} completed',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'A little plan makes mealtimes calmer.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 62,
                  height: 62,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 7,
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.onPrimaryContainer.withValues(alpha: 0.15),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        if (meals.isEmpty)
          const _EmptyMeals()
        else
          ...meals.map(
            (meal) => MealCard(
              meal: meal,
              onToggle: () => controller.toggleMeal(meal),
              onDelete: () => controller.deleteMeal(meal),
              onEdit: () {},
              onCopy: () {},
            ),
          ),
      ],
    );
  }
}

class _EmptyMeals extends StatelessWidget {
  const _EmptyMeals();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Icon(
              Icons.restaurant_menu_outlined,
              size: 42,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'Start today’s plan',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'Use the add button to plan a child-friendly meal.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
