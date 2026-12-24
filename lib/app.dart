import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/child_profile_repository.dart';
import 'data/repositories/food_diary_repository.dart';
import 'data/repositories/water_repository.dart';
import 'data/repositories/growth_repository.dart';
import 'data/repositories/onboarding_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'data/models/app_settings.dart';
import 'features/auth/auth_screen.dart';
import 'features/home/home_screen.dart';
import 'features/meal_plan/meal_plan_controller.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/splash/splash_screen.dart';

class ChildMealPlannerApp extends StatefulWidget {
  const ChildMealPlannerApp({
    required this.controller,
    required this.onboardingRepository,
    required this.onboardingCompleted,
    required this.authRepository,
    required this.authenticated,
    required this.childProfileRepository,
    required this.foodDiaryRepository,
    required this.waterRepository,
    required this.growthRepository,
    required this.settingsRepository,
    super.key,
  });

  final MealPlanController controller;
  final OnboardingRepository onboardingRepository;
  final bool onboardingCompleted;
  final AuthRepository authRepository;
  final bool authenticated;
  final ChildProfileRepository childProfileRepository;
  final FoodDiaryRepository foodDiaryRepository;
  final WaterRepository waterRepository;
  final GrowthRepository growthRepository;
  final SettingsRepository settingsRepository;

  @override
  State<ChildMealPlannerApp> createState() => _ChildMealPlannerAppState();
}

class _ChildMealPlannerAppState extends State<ChildMealPlannerApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final settings = await widget.settingsRepository.load();
    if (mounted) {
      setState(() => _themeMode = _toThemeMode(settings.theme));
    }
  }

  ThemeMode _toThemeMode(AppThemePreference preference) {
    return switch (preference) {
      AppThemePreference.system => ThemeMode.system,
      AppThemePreference.light => ThemeMode.light,
      AppThemePreference.dark => ThemeMode.dark,
    };
  }

  void _onThemeChanged(AppThemePreference preference) {
    setState(() => _themeMode = _toThemeMode(preference));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Child Meal Planner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: _AppEntry(
        controller: widget.controller,
        onboardingRepository: widget.onboardingRepository,
        onboardingCompleted: widget.onboardingCompleted,
        authRepository: widget.authRepository,
        authenticated: widget.authenticated,
        childProfileRepository: widget.childProfileRepository,
        foodDiaryRepository: widget.foodDiaryRepository,
        waterRepository: widget.waterRepository,
        growthRepository: widget.growthRepository,
        settingsRepository: widget.settingsRepository,
        onThemeChanged: _onThemeChanged,
      ),
    );
  }
}

class _AppEntry extends StatefulWidget {
  const _AppEntry({
    required this.controller,
    required this.onboardingRepository,
    required this.onboardingCompleted,
    required this.authRepository,
    required this.authenticated,
    required this.childProfileRepository,
    required this.foodDiaryRepository,
    required this.waterRepository,
    required this.growthRepository,
    required this.settingsRepository,
    required this.onThemeChanged,
  });

  final MealPlanController controller;
  final OnboardingRepository onboardingRepository;
  final bool onboardingCompleted;
  final AuthRepository authRepository;
  final bool authenticated;
  final ChildProfileRepository childProfileRepository;
  final FoodDiaryRepository foodDiaryRepository;
  final WaterRepository waterRepository;
  final GrowthRepository growthRepository;
  final SettingsRepository settingsRepository;
  final ValueChanged<AppThemePreference> onThemeChanged;

  @override
  State<_AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<_AppEntry> {
  int _step = 0;

  void _showOnboarding() {
    setState(
      () => _step = widget.onboardingCompleted
          ? widget.authenticated
                ? 3
                : 2
          : 1,
    );
  }

  Future<void> _completeOnboarding() async {
    await widget.onboardingRepository.complete();
    setState(() => _step = widget.authenticated ? 3 : 2);
  }

  void _showHome() {
    setState(() => _step = 3);
  }

  Future<void> _logout() async {
    await widget.authRepository.logout();
    setState(() => _step = 2);
  }

  @override
  Widget build(BuildContext context) {
    return switch (_step) {
      0 => SplashScreen(onComplete: _showOnboarding),
      1 => OnboardingScreen(onFinished: _completeOnboarding),
      2 => AuthScreen(
        repository: widget.authRepository,
        onAuthenticated: _showHome,
      ),
      _ => HomeScreen(
        controller: widget.controller,
        onLogout: _logout,
        childProfileRepository: widget.childProfileRepository,
        foodDiaryRepository: widget.foodDiaryRepository,
        waterRepository: widget.waterRepository,
        growthRepository: widget.growthRepository,
        settingsRepository: widget.settingsRepository,
        onThemeChanged: widget.onThemeChanged,
      ),
    };
  }
}
