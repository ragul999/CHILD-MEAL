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

  Future<void> _addMeal(MealType initialType) async {
    final meal = await showAddMealSheet(
      context,
      date: _selectedDate,
      initialType: initialType,
    );
    if (meal != null) {
      await widget.controller.addMeal(meal);
    }
  }

  Future<void> _editMeal(Meal meal) async {
    final updated = await showAddMealSheet(
      context,
      date: _selectedDate,
      initialType: meal.type,
      meal: meal,
    );
    if (updated != null) {
      await widget.controller.updateMeal(updated);
    }
  }

  Future<void> _copyMeal(Meal meal) async {
    final targetDate = await showDatePicker(
      context: context,
      firstDate: _weekStart,
      lastDate: _weekStart.add(const Duration(days: 6)),
      initialDate: _selectedDate,
      helpText: 'Copy meal to a day',
    );
    if (targetDate != null) {
      await widget.controller.copyMeal(meal, targetDate);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${meal.title} copied to ${DateFormat.E().format(targetDate)}',
            ),
          ),
        );
      }
    }
  }

  DateTime get _weekStart {
    final today = Meal.normalizeDate(DateTime.now());
    return today.subtract(Duration(days: today.weekday - DateTime.monday));
  }

  List<DateTime> get _weekDays {
    return List.generate(7, (index) => _weekStart.add(Duration(days: index)));
  }

  @override
  Widget build(BuildContext context) {
    final days = _weekDays;
    final meals = widget.controller.mealsForDate(_selectedDate);
    const dailySlots = [
      MealType.breakfast,
      MealType.morningSnack,
      MealType.lunch,
      MealType.eveningSnack,
      MealType.dinner,
    ];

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
        Text(
          DateFormat.yMMMMd().format(_selectedDate),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 14),
        ...dailySlots.expand((type) {
          final slotMeals = meals.where((meal) => meal.type == type).toList();
          return [
            Row(
              children: [
                Icon(type.icon),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    type.label,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _addMeal(type),
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
              ],
            ),
            if (slotMeals.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(14),
                  child: Text('No meal planned for this slot.'),
                ),
              )
            else
              ...slotMeals.map(
                (meal) => MealCard(
                  meal: meal,
                  onToggle: () => widget.controller.toggleMeal(meal),
                  onDelete: () => widget.controller.deleteMeal(meal),
                  onEdit: () => _editMeal(meal),
                  onCopy: () => _copyMeal(meal),
                ),
              ),
            const SizedBox(height: 12),
          ];
        }),
      ],
    );
  }
}
