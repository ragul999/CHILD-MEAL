import 'package:flutter/widgets.dart';

import 'app.dart';
import 'data/repositories/meal_plan_repository.dart';
import 'features/meal_plan/meal_plan_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = MealPlanController(MealPlanRepository());
  await controller.load();
  runApp(ChildMealPlannerApp(controller: controller));
}
