import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';
import 'features/meal_plan/meal_plan_controller.dart';

class ChildMealPlannerApp extends StatelessWidget {
  const ChildMealPlannerApp({required this.controller, super.key});

  final MealPlanController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Child Meal Planner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: HomeScreen(controller: controller),
    );
  }
}
