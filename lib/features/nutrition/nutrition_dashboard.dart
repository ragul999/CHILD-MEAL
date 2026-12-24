import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../data/models/daily_nutrition.dart';

class NutritionDashboard extends StatelessWidget {
  const NutritionDashboard({required this.nutrition, super.key});

  final DailyNutrition nutrition;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final values = [
      nutrition.proteinGrams,
      nutrition.carbohydrateGrams,
      nutrition.fatGrams,
      nutrition.fiberGrams,
    ];
    final total = values.fold<double>(0, (sum, value) => sum + value);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Estimated nutrition',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            const Text('Daily estimate from planned meal ingredients'),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 180,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 3,
                        centerSpaceRadius: 36,
                        sections: total == 0
                            ? [
                                PieChartSectionData(
                                  value: 1,
                                  color: scheme.outlineVariant,
                                  title: '',
                                  radius: 38,
                                ),
                              ]
                            : [
                                _section(values[0], scheme.primary, 'Protein'),
                                _section(values[1], scheme.secondary, 'Carbs'),
                                _section(values[2], scheme.tertiary, 'Fats'),
                                _section(
                                  values[3],
                                  scheme.primaryContainer,
                                  'Fiber',
                                ),
                              ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _NutritionValue(
                        value: '${nutrition.calories.toStringAsFixed(0)} kcal',
                        label: 'Calories',
                      ),
                      const SizedBox(height: 10),
                      _NutritionValue(
                        value: '${nutrition.proteinGrams.toStringAsFixed(1)} g',
                        label: 'Protein',
                      ),
                      const SizedBox(height: 10),
                      _NutritionValue(
                        value:
                            '${nutrition.carbohydrateGrams.toStringAsFixed(1)} g',
                        label: 'Carbohydrates',
                      ),
                      const SizedBox(height: 10),
                      _NutritionValue(
                        value: '${nutrition.fatGrams.toStringAsFixed(1)} g',
                        label: 'Fats',
                      ),
                      const SizedBox(height: 10),
                      _NutritionValue(
                        value: '${nutrition.fiberGrams.toStringAsFixed(1)} g',
                        label: 'Fiber',
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Estimates are approximate and depend on ingredient quantities.',
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ],
        ),
      ),
    );
  }

  PieChartSectionData _section(double value, Color color, String title) {
    return PieChartSectionData(
      value: value,
      color: color,
      title: title,
      titleStyle: const TextStyle(
        color: Colors.white,
        fontSize: 10,
        fontWeight: FontWeight.w700,
      ),
      radius: 42,
    );
  }
}

class _NutritionValue extends StatelessWidget {
  const _NutritionValue({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: Theme.of(context).textTheme.titleMedium),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}
