import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';
import 'features/meal_plan/meal_plan_controller.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/splash/splash_screen.dart';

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
      home: _AppEntry(controller: controller),
    );
  }
}

class _AppEntry extends StatefulWidget {
  const _AppEntry({required this.controller});

  final MealPlanController controller;

  @override
  State<_AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<_AppEntry> {
  int _step = 0;

  void _showOnboarding() {
    setState(() => _step = 1);
  }

  void _showHome() {
    setState(() => _step = 2);
  }

  @override
  Widget build(BuildContext context) {
    return switch (_step) {
      0 => SplashScreen(onComplete: _showOnboarding),
      1 => OnboardingScreen(onFinished: _showHome),
      _ => HomeScreen(controller: widget.controller),
    };
  }
}
