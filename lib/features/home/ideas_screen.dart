import 'package:flutter/material.dart';

import '../../data/models/meal.dart';
import '../../data/models/child_profile.dart';
import '../../data/models/meal_suggestion.dart';
import '../../data/repositories/child_profile_repository.dart';
import '../../data/repositories/smart_suggestion_repository.dart';
import '../meal_plan/meal_plan_controller.dart';

class IdeasScreen extends StatefulWidget {
  const IdeasScreen({
    required this.controller,
    required this.profileRepository,
    super.key,
  });

  final MealPlanController controller;
  final ChildProfileRepository profileRepository;

  @override
  State<IdeasScreen> createState() => _IdeasScreenState();
}

class _IdeasScreenState extends State<IdeasScreen> {
  ChildProfile? _profile;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profiles = await widget.profileRepository.loadProfiles();
    if (mounted) {
      setState(() {
        _profile = profiles.isEmpty ? null : profiles.first;
        _loading = false;
      });
    }
  }

  Future<void> _addIdea(BuildContext context, _MealIdea idea) async {
    final meal = Meal(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: idea.title,
      notes: idea.notes,
      type: idea.type,
      date: Meal.normalizeDate(DateTime.now()),
      prepMinutes: idea.prepMinutes,
      ingredients: idea.ingredients,
    );
    await widget.controller.addMeal(meal);
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${idea.title} added to today')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    final smartSuggestions = _profile == null
        ? const <MealSuggestion>[]
        : const SmartSuggestionRepository().suggestionsFor(_profile!);
    final ideas = smartSuggestions.isEmpty
        ? _ideas
        : smartSuggestions
              .map(
                (suggestion) => _MealIdea(
                  title: suggestion.title,
                  notes: suggestion.description,
                  type: suggestion.type,
                  prepMinutes: suggestion.prepMinutes,
                  ingredients: suggestion.ingredients,
                ),
              )
              .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
      children: [
        Text('Meal ideas', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(
          'Tap an idea to add it to today’s plan.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 18),
        if (_profile != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Smart suggestions for ${_profile!.name} • ${_profile!.ageCategory?.label ?? '${_profile!.age} years'}',
              ),
            ),
          ),
        const SizedBox(height: 12),
        ...ideas.map(
          (idea) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: CircleAvatar(
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.secondaryContainer,
                child: Icon(idea.type.icon),
              ),
              title: Text(idea.title),
              subtitle: Text(
                '${idea.type.label} • ${idea.prepMinutes} min\n${idea.notes}',
              ),
              trailing: const Icon(Icons.add_circle_outline),
              onTap: () => _addIdea(context, idea),
            ),
          ),
        ),
      ],
    );
  }
}

class _MealIdea {
  const _MealIdea({
    required this.title,
    required this.notes,
    required this.type,
    required this.prepMinutes,
    required this.ingredients,
  });

  final String title;
  final String notes;
  final MealType type;
  final int prepMinutes;
  final List<String> ingredients;
}

const _ideas = [
  _MealIdea(
    title: 'Sunshine egg muffin',
    notes: 'A soft egg and vegetable muffin for little hands.',
    type: MealType.breakfast,
    prepMinutes: 20,
    ingredients: ['Egg', 'Spinach', 'Cheese'],
  ),
  _MealIdea(
    title: 'Pea and pasta stars',
    notes: 'A gentle, mildly seasoned pasta dish.',
    type: MealType.lunch,
    prepMinutes: 18,
    ingredients: ['Pasta', 'Peas', 'Cream cheese'],
  ),
  _MealIdea(
    title: 'Sweet potato fish cakes',
    notes: 'Serve with soft peas or mashed avocado.',
    type: MealType.dinner,
    prepMinutes: 30,
    ingredients: ['White fish', 'Sweet potato', 'Peas'],
  ),
  _MealIdea(
    title: 'Melon yogurt pot',
    notes: 'A refreshing snack with soft fruit pieces.',
    type: MealType.snack,
    prepMinutes: 5,
    ingredients: ['Melon', 'Yogurt', 'Oats'],
  ),
];
