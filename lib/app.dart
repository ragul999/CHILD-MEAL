import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'data/repositories/onboarding_repository.dart';
import 'features/home/home_screen.dart';
import 'features/meal_plan/meal_plan_controller.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/splash/splash_screen.dart';

class ChildMealPlannerApp extends StatelessWidget {
  const ChildMealPlannerApp({
    required this.controller,
    required this.onboardingRepository,
    required this.onboardingCompleted,
    super.key,
  });

  final MealPlanController controller;
  final OnboardingRepository onboardingRepository;
  final bool onboardingCompleted;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Child Meal Planner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: _AppEntry(
        controller: controller,
        onboardingRepository: onboardingRepository,
        onboardingCompleted: onboardingCompleted,
      ),
    );
  }
}

class _AppEntry extends StatefulWidget {
  const _AppEntry({
    required this.controller,
    required this.onboardingRepository,
    required this.onboardingCompleted,
  });

  final MealPlanController controller;
  final OnboardingRepository onboardingRepository;
  final bool onboardingCompleted;

  @override
  State<_AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<_AppEntry> {
  int _step = 0;

  void _showOnboarding() {
    setState(() => _step = widget.onboardingCompleted ? 2 : 1);
  }

  Future<void> _completeOnboarding() async {
    await widget.onboardingRepository.complete();
    setState(() => _step = 2);
  }

  @override
  Widget build(BuildContext context) {
    return switch (_step) {
      0 => SplashScreen(onComplete: _showOnboarding),
      1 => OnboardingScreen(onFinished: _completeOnboarding),
      _ => HomeScreen(controller: widget.controller),
    };
  }
}
