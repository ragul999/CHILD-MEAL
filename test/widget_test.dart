import 'package:child_meal_planner/core/theme/app_colors.dart';
import 'package:child_meal_planner/core/theme/app_theme.dart';
import 'package:child_meal_planner/core/widgets/app_button.dart';
import 'package:child_meal_planner/core/widgets/app_card.dart';
import 'package:child_meal_planner/data/models/meal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('meal JSON round trip preserves planner data', () {
    final meal = Meal(
      id: 'meal-1',
      title: 'Rainbow wraps',
      notes: 'Cut into small pinwheels.',
      type: MealType.lunch,
      date: DateTime(2026, 12, 24),
      prepMinutes: 15,
      ingredients: const ['Wrap', 'Carrot'],
    );

    final restored = Meal.fromJson(meal.toJson());

    expect(restored.id, meal.id);
    expect(restored.title, meal.title);
    expect(restored.type, meal.type);
    expect(restored.ingredients, meal.ingredients);
  });

  test('light and dark themes use the mint, orange and cream palette', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();

    expect(light.colorScheme.primary, AppColors.mintDark);
    expect(light.colorScheme.secondary, AppColors.orangeDark);
    expect(light.colorScheme.surface, AppColors.cream);
    expect(dark.colorScheme.primary, AppColors.mint);
    expect(dark.colorScheme.secondary, AppColors.orange);
    expect(dark.colorScheme.surface, AppColors.darkSurface);
  });

  testWidgets('reusable button and card render with Material 3', (
    tester,
  ) async {
    var pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: AppCard(
            child: AppButton(
              label: 'Plan meal',
              icon: Icons.add,
              onPressed: () => pressed = true,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Plan meal'), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    expect(pressed, isTrue);
  });
}
