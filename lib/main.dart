import 'package:flutter/widgets.dart';

import 'app.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/child_profile_repository.dart';
import 'data/repositories/food_diary_repository.dart';
import 'data/repositories/water_repository.dart';
import 'data/repositories/growth_repository.dart';
import 'data/repositories/meal_plan_repository.dart';
import 'data/repositories/onboarding_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'features/meal_plan/meal_plan_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = MealPlanController(MealPlanRepository());
  final onboardingRepository = OnboardingRepository();
  final authRepository = AuthRepository();
  final settingsRepository = SettingsRepository();
  final childProfileRepository = ChildProfileRepository();
  final foodDiaryRepository = FoodDiaryRepository(
    database: await childProfileRepository.database,
  );
  final waterRepository = WaterRepository(
    database: await childProfileRepository.database,
  );
  final growthRepository = GrowthRepository(
    database: await childProfileRepository.database,
  );
  await controller.load();
  final onboardingCompleted = await onboardingRepository.isCompleted();
  final authenticated = await authRepository.isAuthenticated();
  runApp(
    ChildMealPlannerApp(
      controller: controller,
      onboardingRepository: onboardingRepository,
      onboardingCompleted: onboardingCompleted,
      authRepository: authRepository,
      authenticated: authenticated,
      childProfileRepository: childProfileRepository,
      foodDiaryRepository: foodDiaryRepository,
      waterRepository: waterRepository,
      growthRepository: growthRepository,
      settingsRepository: settingsRepository,
    ),
  );
}
