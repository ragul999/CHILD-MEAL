import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';
import '../../../data/models/meal.dart';

class MealCard extends StatelessWidget {
  const MealCard({
    required this.meal,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
    required this.onCopy,
    super.key,
  });

  final Meal meal;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Dismissible(
      key: ValueKey(meal.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(Icons.delete_outline, color: scheme.onErrorContainer),
      ),
      onDismissed: (_) => onDelete(),
      child: AppCard(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(value: meal.isDone, onChanged: (_) => onToggle()),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(meal.type.icon, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        meal.type.label,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Copy meal',
                        visualDensity: VisualDensity.compact,
                        onPressed: onCopy,
                        icon: const Icon(Icons.copy_outlined),
                      ),
                      IconButton(
                        tooltip: 'Edit meal',
                        visualDensity: VisualDensity.compact,
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit_outlined),
                      ),
                      Text(
                        '${meal.prepMinutes} min',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    meal.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      decoration: meal.isDone
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  if (meal.notes.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      meal.notes,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  if (meal.ingredients.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: meal.ingredients
                          .map(
                            (ingredient) => Chip(
                              label: Text(ingredient),
                              visualDensity: VisualDensity.compact,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
