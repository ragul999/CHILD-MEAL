import 'package:flutter/material.dart';

import '../../data/models/grocery_item.dart';
import '../../data/repositories/grocery_list_generator.dart';
import '../../data/repositories/shopping_list_repository.dart';
import '../meal_plan/meal_plan_controller.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({
    required this.controller,
    required this.repository,
    super.key,
  });

  final MealPlanController controller;
  final ShoppingListRepository repository;

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  Set<String> _checked = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadChecked();
  }

  Future<void> _loadChecked() async {
    final checked = await widget.repository.loadChecked();
    if (mounted) {
      setState(() {
        _checked = checked;
        _loading = false;
      });
    }
  }

  Future<void> _toggle(GroceryItem item) async {
    await widget.repository.toggle(item.id);
    setState(() {
      if (_checked.contains(item.id)) {
        _checked.remove(item.id);
      } else {
        _checked.add(item.id);
      }
    });
  }

  DateTime get _weekStart {
    final today = DateTime.now();
    final normalized = DateTime(today.year, today.month, today.day);
    return normalized.subtract(Duration(days: today.weekday - DateTime.monday));
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return AnimatedBuilder(
      animation: widget.controller,
      builder: (_, _) {
        final end = _weekStart.add(const Duration(days: 7));
        final weeklyMeals = widget.controller.meals
            .where(
              (meal) =>
                  !meal.date.isBefore(_weekStart) && meal.date.isBefore(end),
            )
            .toList();
        final items = const GroceryListGenerator().generate(weeklyMeals);

        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
          children: [
            Text(
              'Shopping list',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'Generated from this week’s meal plan.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 18),
            if (items.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Add meals to your weekly plan to generate a shopping list.',
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else
              ...GroceryCategory.values.expand((category) {
                final categoryItems = items
                    .where((item) => item.category == category)
                    .toList();
                if (categoryItems.isEmpty) {
                  return const <Widget>[];
                }
                return [
                  Text(
                    category.label,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  ...categoryItems.map(
                    (item) => Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: CheckboxListTile(
                        value: _checked.contains(item.id),
                        title: Text(item.name),
                        onChanged: (_) => _toggle(item),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ];
              }),
          ],
        );
      },
    );
  }
}
