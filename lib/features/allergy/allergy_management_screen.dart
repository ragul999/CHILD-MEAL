import 'package:flutter/material.dart';

import '../../core/widgets/app_button.dart';
import '../../data/models/allergen.dart';
import '../../data/models/child_profile.dart';
import '../../data/models/meal_suggestion.dart';
import '../../data/repositories/child_profile_repository.dart';
import '../../data/repositories/smart_suggestion_repository.dart';
import 'allergy_filter.dart';

class AllergyManagementScreen extends StatefulWidget {
  const AllergyManagementScreen({
    required this.profile,
    required this.repository,
    super.key,
  });

  final ChildProfile profile;
  final ChildProfileRepository repository;

  @override
  State<AllergyManagementScreen> createState() =>
      _AllergyManagementScreenState();
}

class _AllergyManagementScreenState extends State<AllergyManagementScreen> {
  late Set<Allergen> _selected;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _selected = AllergyFilter.managedAllergens
        .where(
          (allergen) => widget.profile.allergies.any(
            (label) => label.toLowerCase() == allergen.label.toLowerCase(),
          ),
        )
        .toSet();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final updated = widget.profile.copyWith(
      allergies: _selected.map((allergen) => allergen.label).toList(),
    );
    try {
      await widget.repository.updateProfile(updated);
      if (mounted) {
        Navigator.of(context).pop(updated);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Allergies could not be saved.')),
        );
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const filter = AllergyFilter();
    const suggestions = SmartSuggestionRepository();
    final matching = filter.matchingRecipes<MealSuggestion>(
      suggestions.allSuggestions,
      _selected,
      (recipe) => recipe.allergens,
    );
    final safe = filter.safeRecipes<MealSuggestion>(
      suggestions.allSuggestions,
      _selected,
      (recipe) => recipe.allergens,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Allergy management')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          Text(
            '${widget.profile.name}’s allergies',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Select allergens to filter matching recipe suggestions.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
          ...AllergyFilter.managedAllergens.map(
            (allergen) => CheckboxListTile(
              value: _selected.contains(allergen),
              title: Text(allergen.label),
              onChanged: (value) => setState(() {
                if (value == true) {
                  _selected.add(allergen);
                } else {
                  _selected.remove(allergen);
                }
              }),
            ),
          ),
          const SizedBox(height: 18),
          Card(
            color: Theme.of(context).colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.warning_amber_outlined,
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Recipe warnings',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    matching.isEmpty
                        ? 'No matching recipes in the current suggestion set.'
                        : '${matching.length} recipe(s) match selected allergens: '
                              '${matching.map((recipe) => recipe.title).join(', ')}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                '${safe.length} allergy-safe recipe suggestions available.',
              ),
            ),
          ),
          const SizedBox(height: 20),
          AppButton(
            label: 'Save allergies',
            icon: Icons.save_outlined,
            isLoading: _saving,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}
