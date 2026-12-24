import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/models/meal.dart';
import '../meal_plan/meal_plan_controller.dart';
import '../meal_plan/widgets/add_meal_sheet.dart';
import '../meal_plan/widgets/meal_card.dart';

class PlannerScreen extends StatefulWidget {
  const PlannerScreen({required this.controller, super.key});

  final MealPlanController controller;

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = Meal.normalizeDate(DateTime.now());
  }

  Future<void> _addMeal() async {
    final meal = await showAddMealSheet(context, date: _selectedDate);
    if (meal != null) {
      await widget.controller.addMeal(meal);
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = Meal.normalizeDate(DateTime.now());
    final days = List.generate(7, (index) => today.add(Duration(days: index)));
    final meals = widget.controller.mealsForDate(_selectedDate);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
      children: [
        Text(
          'Weekly planner',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Choose a day, then add meals that fit your family.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 78,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: days.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, index) {
              final day = days[index];
              final selected = Meal.isSameDate(day, _selectedDate);
              return ChoiceChip(
                selected: selected,
                labelPadding: const EdgeInsets.symmetric(horizontal: 8),
                label: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(DateFormat.E().format(day)),
                    Text(
                      DateFormat.d().format(day),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                onSelected: (_) => setState(() => _selectedDate = day),
              );
            },
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: Text(
                DateFormat.yMMMMd().format(_selectedDate),
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            FilledButton.icon(
              onPressed: _addMeal,
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (meals.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Nothing planned for this day yet.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          )
        else
          ...meals.map(
            (meal) => MealCard(
              meal: meal,
              onToggle: () => widget.controller.toggleMeal(meal),
              onDelete: () => widget.controller.deleteMeal(meal),
            ),
          ),
      ],
    );
  }
}
