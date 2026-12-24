import 'package:flutter/material.dart';

import '../../data/models/age_category.dart';
import '../../data/models/child_profile.dart';

class AgeSuggestionsScreen extends StatelessWidget {
  const AgeSuggestionsScreen({
    required this.profile,
    required this.category,
    super.key,
  });

  final ChildProfile profile;
  final AgeCategory category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${profile.name}’s food ideas')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.label,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    category.guidance,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'General food suggestions',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          ...category.suggestions.map(
            (suggestion) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(
                  Icons.restaurant_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(suggestion),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Food safety and guidance',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'These are general ideas, not medical advice or a diagnosis. '
                    'Always consider allergies, individual preferences and '
                    'appropriate textures. Supervise young children while eating '
                    'and ask a healthcare professional for personal concerns.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
