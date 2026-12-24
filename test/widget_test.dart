import 'package:child_meal_planner/core/theme/app_colors.dart';
import 'package:child_meal_planner/core/theme/app_theme.dart';
import 'package:child_meal_planner/core/widgets/app_button.dart';
import 'package:child_meal_planner/core/widgets/app_card.dart';
import 'package:child_meal_planner/core/widgets/healthy_food_illustration.dart';
import 'package:child_meal_planner/core/widgets/balanced_food_plate.dart';
import 'package:child_meal_planner/data/models/meal.dart';
import 'package:child_meal_planner/data/models/child_profile.dart';
import 'package:child_meal_planner/data/models/age_category.dart';
import 'package:child_meal_planner/data/models/allergen.dart';
import 'package:child_meal_planner/data/models/food_category.dart';
import 'package:child_meal_planner/data/models/food.dart';
import 'package:child_meal_planner/data/models/breakfast_recipe.dart';
import 'package:child_meal_planner/data/models/lunch_recipe.dart';
import 'package:child_meal_planner/data/models/dinner_recipe.dart';
import 'package:child_meal_planner/data/models/snack_recipe.dart';
import 'package:child_meal_planner/data/models/recipe_detail.dart';
import 'package:child_meal_planner/data/models/nutrition_information.dart';
import 'package:child_meal_planner/data/models/daily_nutrition.dart';
import 'package:child_meal_planner/data/models/food_diary_entry.dart';
import 'package:child_meal_planner/data/models/grocery_item.dart';
import 'package:child_meal_planner/data/models/reminder_settings.dart';
import 'package:child_meal_planner/data/models/weekly_report.dart';
import 'package:child_meal_planner/data/models/app_settings.dart';
import 'package:child_meal_planner/data/repositories/auth_repository.dart';
import 'package:child_meal_planner/data/repositories/child_profile_repository.dart';
import 'package:child_meal_planner/data/repositories/meal_plan_repository.dart';
import 'package:child_meal_planner/data/repositories/growth_repository.dart';
import 'package:child_meal_planner/data/repositories/food_database.dart';
import 'package:child_meal_planner/data/repositories/indian_breakfast_database.dart';
import 'package:child_meal_planner/data/repositories/indian_lunch_database.dart';
import 'package:child_meal_planner/data/repositories/indian_dinner_database.dart';
import 'package:child_meal_planner/data/repositories/healthy_snack_database.dart';
import 'package:child_meal_planner/data/repositories/nutrition_estimator.dart';
import 'package:child_meal_planner/data/repositories/water_repository.dart';
import 'package:child_meal_planner/data/repositories/food_diary_repository.dart';
import 'package:child_meal_planner/data/repositories/grocery_list_generator.dart';
import 'package:child_meal_planner/data/repositories/shopping_list_repository.dart';
import 'package:child_meal_planner/data/repositories/reminder_settings_repository.dart';
import 'package:child_meal_planner/data/repositories/favorites_repository.dart';
import 'package:child_meal_planner/data/repositories/recipe_catalog.dart';
import 'package:child_meal_planner/data/repositories/settings_repository.dart';
import 'package:child_meal_planner/data/repositories/data_backup_repository.dart';
import 'package:child_meal_planner/data/repositories/smart_suggestion_repository.dart';
import 'package:child_meal_planner/data/repositories/onboarding_repository.dart';
import 'package:child_meal_planner/features/auth/auth_screen.dart';
import 'package:child_meal_planner/features/home/dashboard_screen.dart';
import 'package:child_meal_planner/features/allergy/allergy_filter.dart';
import 'package:child_meal_planner/features/reports/weekly_report_screen.dart';
import 'package:child_meal_planner/features/onboarding/onboarding_screen.dart';
import 'package:child_meal_planner/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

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

  testWidgets('splash shows logo, tagline and completes', (tester) async {
    var completed = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: SplashScreen(onComplete: () => completed = true),
      ),
    );

    expect(find.text('Child Meal Planner'), findsOneWidget);
    expect(find.text('Healthy Food, Happy Growth'), findsOneWidget);
    expect(find.byType(HealthyFoodIllustration), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    expect(completed, isTrue);
  });

  testWidgets('onboarding advances and finishes', (tester) async {
    var finished = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: OnboardingScreen(onFinished: () async => finished = true),
      ),
    );

    expect(find.text('Healthy meals for growing children'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Track nutrition with confidence'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Plan your whole week'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    expect(finished, isTrue);
  });

  testWidgets('skip completes onboarding', (tester) async {
    var finished = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: OnboardingScreen(onFinished: () async => finished = true),
      ),
    );

    await tester.tap(find.text('Skip'));
    expect(finished, isTrue);
  });

  test('onboarding completion persists with shared preferences', () async {
    SharedPreferences.setMockInitialValues({});
    final repository = OnboardingRepository();

    expect(await repository.isCompleted(), isFalse);
    await repository.complete();
    expect(await repository.isCompleted(), isTrue);
  });

  testWidgets('auth validation and local demo mode', (tester) async {
    SharedPreferences.setMockInitialValues({});
    var authenticated = false;
    final repository = AuthRepository();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: AuthScreen(
          repository: repository,
          onAuthenticated: () => authenticated = true,
        ),
      ),
    );

    await tester.tap(find.text('Login'));
    await tester.pump();
    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);

    await tester.tap(find.text('Continue in local demo mode'));
    await tester.pumpAndSettle();
    expect(authenticated, isTrue);
    expect(await repository.isAuthenticated(), isTrue);
  });

  test('auth stores only salted password hashes', () async {
    SharedPreferences.setMockInitialValues({});
    final repository = AuthRepository();

    await repository.register(
      email: 'parent@example.com',
      password: 'secret-password',
    );

    final preferences = await SharedPreferences.getInstance();
    final account = preferences.getString('child_meal_planner.auth.account')!;
    expect(account, isNot(contains('secret-password')));
    expect(account, contains('passwordHash'));
    expect(account, contains('salt'));

    await repository.logout();
    expect(await repository.isAuthenticated(), isFalse);
    await repository.login(
      email: 'parent@example.com',
      password: 'secret-password',
    );
    expect(await repository.isAuthenticated(), isTrue);
  });

  test('child profiles persist in sqflite', () async {
    sqfliteFfiInit();
    final database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
    );
    final repository = ChildProfileRepository(database: database);
    await repository.ensureSchema(database);

    final profile = await repository.addProfile(
      name: 'Mia',
      dateOfBirth: DateTime(2020, 5, 10),
      dietaryPreferences: ['Vegetarian'],
      allergies: ['Milk'],
      imagePath: '/images/mia.jpg',
    );
    final loaded = await repository.loadProfiles();

    expect(loaded, hasLength(1));
    expect(loaded.single.name, 'Mia');
    expect(loaded.single.age, profile.age);
    expect(loaded.single.dietaryPreferences, ['Vegetarian']);
    expect(loaded.single.allergies, ['Milk']);
    expect(loaded.single.imagePath, '/images/mia.jpg');

    await repository.deleteProfile(profile.id);
    expect(await repository.loadProfiles(), isEmpty);
    await database.close();
  });

  test('child profile calculates age', () {
    final profile = ChildProfile(
      id: 1,
      name: 'Noah',
      dateOfBirth: DateTime.now().subtract(const Duration(days: 365 * 6)),
      dietaryPreferences: const [],
      allergies: const [],
    );

    expect(profile.age, 5);
  });

  test('age categories cover all requested child age ranges', () {
    expect(AgeCategory.fromAge(2), AgeCategory.ages2To3);
    expect(AgeCategory.fromAge(3), AgeCategory.ages2To3);
    expect(AgeCategory.fromAge(4), AgeCategory.ages4To6);
    expect(AgeCategory.fromAge(6), AgeCategory.ages4To6);
    expect(AgeCategory.fromAge(7), AgeCategory.ages7To9);
    expect(AgeCategory.fromAge(9), AgeCategory.ages7To9);
    expect(AgeCategory.fromAge(10), AgeCategory.ages10To12);
    expect(AgeCategory.fromAge(12), AgeCategory.ages10To12);
    expect(AgeCategory.fromAge(13), isNull);
  });

  test('age categories provide suitable general suggestions', () {
    expect(AgeCategory.ages2To3.suggestions, isNotEmpty);
    expect(
      AgeCategory.ages2To3.suggestions.join(' ').toLowerCase(),
      contains('soft'),
    );
    expect(AgeCategory.ages10To12.suggestions, isNotEmpty);
    expect(
      AgeCategory.ages10To12.suggestions.join(' ').toLowerCase(),
      contains('prepare simple meals'),
    );
  });

  test('growth records persist in sqflite', () async {
    sqfliteFfiInit();
    final database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
    );
    final profileRepository = ChildProfileRepository(database: database);
    await profileRepository.ensureSchema(database);
    final growthRepository = GrowthRepository(database: database);
    await growthRepository.ensureSchema(database);

    final profile = await profileRepository.addProfile(
      name: 'Mia',
      dateOfBirth: DateTime(2020, 5, 10),
      dietaryPreferences: const [],
      allergies: const [],
    );
    await growthRepository.addRecord(
      childId: profile.id,
      date: DateTime(2026, 1, 1),
      heightCm: 110,
      weightKg: 18,
    );
    await growthRepository.addRecord(
      childId: profile.id,
      date: DateTime(2026, 6, 1),
      heightCm: 112,
      weightKg: 19,
    );

    final records = await growthRepository.loadRecords(profile.id);
    expect(records, hasLength(2));
    expect(records.first.heightCm, 110);
    expect(records.last.weightKg, 19);

    await growthRepository.deleteRecord(records.first.id);
    expect(await growthRepository.loadRecords(profile.id), hasLength(1));
    await database.close();
  });

  test('nutrition summary counts meals, completed items and produce', () {
    final summary = NutritionSummary.fromMeals([
      Meal(
        id: 'one',
        title: 'Apple oats',
        notes: '',
        type: MealType.breakfast,
        date: DateTime.now(),
        prepMinutes: 10,
        ingredients: const ['Apple', 'Oats'],
        isDone: true,
      ),
      Meal(
        id: 'two',
        title: 'Veggie wraps',
        notes: '',
        type: MealType.lunch,
        date: DateTime.now(),
        prepMinutes: 15,
        ingredients: const ['Carrot', 'Cucumber'],
      ),
    ]);

    expect(summary.meals, 2);
    expect(summary.completed, 1);
    expect(summary.produce, 3);
  });

  test('daily meal planner persists add edit and delete in sqflite', () async {
    sqfliteFfiInit();
    final database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
    );
    final repository = MealPlanRepository(database: database);
    await repository.ensureSchema(database);

    final breakfast = Meal(
      id: 'breakfast-1',
      title: 'Idli',
      notes: 'Soft and warm',
      type: MealType.breakfast,
      date: DateTime(2026, 12, 24),
      prepMinutes: 20,
      ingredients: const ['Idli batter'],
    );
    await repository.addMeal(breakfast);
    expect(await repository.loadMeals(), hasLength(1));

    final edited = breakfast.copyWith(title: 'Rava idli', prepMinutes: 25);
    await repository.updateMeal(edited);
    final loaded = await repository.loadMeals();
    expect(loaded.single.title, 'Rava idli');
    expect(loaded.single.prepMinutes, 25);

    await repository.deleteMeal(edited.id);
    expect(await repository.loadMeals(), isEmpty);
    await database.close();
  });

  test('daily meal slots include breakfast and both snacks', () {
    expect(MealType.breakfast.label, 'Breakfast');
    expect(MealType.morningSnack.label, 'Morning snack');
    expect(MealType.lunch.label, 'Lunch');
    expect(MealType.eveningSnack.label, 'Evening snack');
    expect(MealType.dinner.label, 'Dinner');
  });

  test('copying a meal creates a local plan on another day', () async {
    sqfliteFfiInit();
    final database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
    );
    final repository = MealPlanRepository(database: database);
    await repository.ensureSchema(database);
    final meal = Meal(
      id: 'monday-breakfast',
      title: 'Idli',
      notes: 'Soft and warm',
      type: MealType.breakfast,
      date: DateTime(2026, 12, 21),
      prepMinutes: 20,
      ingredients: const ['Idli batter'],
    );
    await repository.addMeal(meal);
    await repository.copyMeal(meal: meal, targetDate: DateTime(2026, 12, 22));

    final loaded = await repository.loadMeals();
    expect(loaded, hasLength(2));
    expect(
      loaded.any(
        (item) =>
            item.title == 'Idli' &&
            Meal.isSameDate(item.date, DateTime(2026, 12, 22)),
      ),
      isTrue,
    );
    expect(loaded.last.isDone, isFalse);
    await database.close();
  });

  test('food database covers requested categories', () {
    const database = FoodDatabase();
    expect(database.byCategory(FoodCategory.fruits), isNotEmpty);
    expect(database.byCategory(FoodCategory.vegetables), isNotEmpty);
    expect(database.byCategory(FoodCategory.cereals), isNotEmpty);
    expect(database.byCategory(FoodCategory.pulses), isNotEmpty);
    expect(database.byCategory(FoodCategory.dairy), isNotEmpty);
    expect(database.byCategory(FoodCategory.protein), isNotEmpty);
    expect(database.byCategory(FoodCategory.healthyFats), isNotEmpty);
  });

  test('food database includes allergens and nutrition information', () {
    const database = FoodDatabase();
    final milk = database.findById('milk')!;
    final apple = database.findById('apple')!;

    expect(milk.allergens, contains(Allergen.milk));
    expect(milk.nutrition.proteinGrams, greaterThan(0));
    expect(milk.nutrition.calories, greaterThan(0));
    expect(apple.allergens, isEmpty);
    expect(apple.nutrition.fiberGrams, greaterThan(0));
  });

  test('food model JSON round trip preserves database fields', () {
    const database = FoodDatabase();
    final original = database.findById('wholewheat-bread')!;
    final restored = Food.fromJson(original.toJson());

    expect(restored.id, original.id);
    expect(restored.category, original.category);
    expect(restored.allergens, original.allergens);
    expect(restored.nutrition.calories, original.nutrition.calories);
  });

  test('Indian breakfast database contains at least 20 recipes', () {
    expect(IndianBreakfastDatabase.recipes.length, greaterThanOrEqualTo(20));
  });

  test('Indian breakfast database includes requested recipes', () {
    const database = IndianBreakfastDatabase();
    expect(database.findById('rava-idli'), isNotNull);
    expect(database.findById('masala-dosa'), isNotNull);
    expect(database.findById('vegetable-upma'), isNotNull);
    expect(database.findById('apple-oats-bowl'), isNotNull);
    expect(database.findById('tropical-fruit-bowl'), isNotNull);
  });

  test('breakfast recipes include ingredients and instructions', () {
    const database = IndianBreakfastDatabase();
    final recipe = database.findById('rava-idli')!;

    expect(recipe.ingredients, isNotEmpty);
    expect(recipe.instructions, isNotEmpty);
    expect(recipe.instructions.every((step) => step.trim().isNotEmpty), isTrue);
    expect(recipe.prepMinutes, greaterThan(0));
  });

  test('breakfast recipe JSON round trip preserves instructions', () {
    const database = IndianBreakfastDatabase();
    final original = database.findById('moong-dosa')!;
    final restored = BreakfastRecipe.fromJson(original.toJson());

    expect(restored.name, original.name);
    expect(restored.ingredients, original.ingredients);
    expect(restored.instructions, original.instructions);
  });

  test('Indian lunch database contains at least 20 recipes', () {
    expect(IndianLunchDatabase.recipes.length, greaterThanOrEqualTo(20));
  });

  test('Indian lunch database includes requested recipes', () {
    const database = IndianLunchDatabase();
    expect(database.findById('vegetable-rice'), isNotNull);
    expect(database.findById('toor-dal'), isNotNull);
    expect(database.findById('vegetable-khichdi'), isNotNull);
    expect(database.findById('chapati-sabzi'), isNotNull);
    expect(database.findById('curd-rice'), isNotNull);
  });

  test('lunch recipes include ingredients and instructions', () {
    const database = IndianLunchDatabase();
    final recipe = database.findById('vegetable-khichdi')!;

    expect(recipe.ingredients, isNotEmpty);
    expect(recipe.instructions, isNotEmpty);
    expect(recipe.instructions.every((step) => step.trim().isNotEmpty), isTrue);
    expect(recipe.prepMinutes, greaterThan(0));
  });

  test('lunch recipe JSON round trip preserves instructions', () {
    const database = IndianLunchDatabase();
    final original = database.findById('curd-rice')!;
    final restored = LunchRecipe.fromJson(original.toJson());

    expect(restored.name, original.name);
    expect(restored.ingredients, original.ingredients);
    expect(restored.instructions, original.instructions);
  });

  test('Indian dinner database contains at least 20 recipes', () {
    expect(IndianDinnerDatabase.recipes.length, greaterThanOrEqualTo(20));
  });

  test(
    'Indian dinner database includes vegetarian and non-vegetarian choices',
    () {
      const database = IndianDinnerDatabase();
      expect(database.byType(DinnerType.vegetarian), isNotEmpty);
      expect(database.byType(DinnerType.nonVegetarian), isNotEmpty);
      expect(database.findById('palak-paneer')!.type, DinnerType.vegetarian);
      expect(
        database.findById('chicken-curry')!.type,
        DinnerType.nonVegetarian,
      );
    },
  );

  test('dinner recipes include ingredients instructions and allergens', () {
    const database = IndianDinnerDatabase();
    final paneer = database.findById('palak-paneer')!;
    final chicken = database.findById('chicken-curry')!;

    expect(paneer.ingredients, isNotEmpty);
    expect(paneer.instructions, isNotEmpty);
    expect(paneer.allergens, contains(Allergen.milk));
    expect(chicken.ingredients, isNotEmpty);
    expect(chicken.instructions, isNotEmpty);
    expect(chicken.allergens, isEmpty);
  });

  test('dinner recipe JSON round trip preserves allergen information', () {
    const database = IndianDinnerDatabase();
    final original = database.findById('fish-curry')!;
    final restored = DinnerRecipe.fromJson(original.toJson());

    expect(restored.name, original.name);
    expect(restored.type, original.type);
    expect(restored.ingredients, original.ingredients);
    expect(restored.instructions, original.instructions);
    expect(restored.allergens, contains(Allergen.fish));
  });

  test('healthy snack database contains at least 20 recipes', () {
    expect(HealthySnackDatabase.recipes.length, greaterThanOrEqualTo(20));
  });

  test('healthy snack database includes requested snack types', () {
    const database = HealthySnackDatabase();
    expect(database.findById('apple-banana-fruit-cup'), isNotNull);
    expect(database.findById('roasted-chana'), isNotNull);
    expect(database.findById('papaya-yogurt-cup'), isNotNull);
    expect(database.findById('ragi-cookies'), isNotNull);
  });

  test('snack recipes include ingredients and preparation steps', () {
    const database = HealthySnackDatabase();
    final recipe = database.findById('roasted-chana')!;

    expect(recipe.ingredients, isNotEmpty);
    expect(recipe.instructions, isNotEmpty);
    expect(recipe.instructions.every((step) => step.trim().isNotEmpty), isTrue);
    expect(recipe.prepMinutes, greaterThan(0));
  });

  test('snack recipe JSON round trip preserves preparation details', () {
    const database = HealthySnackDatabase();
    final original = database.findById('banana-yogurt-dip')!;
    final restored = SnackRecipe.fromJson(original.toJson());

    expect(restored.name, original.name);
    expect(restored.ingredients, original.ingredients);
    expect(restored.instructions, original.instructions);
    expect(restored.isHomemade, original.isHomemade);
  });

  test('recipe detail JSON round trip preserves nutrition and allergens', () {
    final original = RecipeDetail(
      id: 'idli',
      name: 'Idli',
      description: 'Steamed rice-lentil cakes.',
      ingredients: const ['Idli batter'],
      instructions: const ['Steam until firm.'],
      prepMinutes: 20,
      servings: 4,
      nutrition: const NutritionInformation(
        calories: 140,
        proteinGrams: 5,
        carbohydrateGrams: 28,
        fatGrams: 1,
        fiberGrams: 2,
      ),
      allergens: const [Allergen.milk],
    );
    final restored = RecipeDetail.fromJson(original.toJson());

    expect(restored.name, original.name);
    expect(restored.nutrition.calories, original.nutrition.calories);
    expect(restored.allergens, contains(Allergen.milk));
  });

  test('favorites repository persists recipe IDs', () async {
    SharedPreferences.setMockInitialValues({});
    final repository = FavoritesRepository();

    expect(await repository.isFavorite('idli'), isFalse);
    await repository.toggle('idli');
    expect(await repository.isFavorite('idli'), isTrue);
    await repository.toggle('idli');
    expect(await repository.isFavorite('idli'), isFalse);
  });

  test('smart suggestions never include recorded allergens', () {
    final profile = ChildProfile(
      id: 1,
      name: 'Mia',
      dateOfBirth: DateTime.now().subtract(const Duration(days: 365 * 8)),
      dietaryPreferences: const ['Vegetarian'],
      allergies: const ['Milk', 'Fish'],
    );
    const repository = SmartSuggestionRepository();
    final suggestions = repository.suggestionsFor(profile);

    expect(suggestions, isNotEmpty);
    expect(
      suggestions.any(
        (suggestion) => suggestion.allergens.any(
          (allergen) => allergen == Allergen.milk || allergen == Allergen.fish,
        ),
      ),
      isFalse,
    );
  });

  test('smart suggestions match age and dietary preferences', () {
    final profile = ChildProfile(
      id: 1,
      name: 'Noah',
      dateOfBirth: DateTime.now().subtract(const Duration(days: 365 * 5)),
      dietaryPreferences: const ['Vegan'],
      allergies: const [],
    );
    const repository = SmartSuggestionRepository();
    final suggestions = repository.suggestionsFor(profile);

    expect(suggestions, isNotEmpty);
    expect(
      suggestions.every(
        (suggestion) => suggestion.dietaryTags.contains('vegan'),
      ),
      isTrue,
    );
    expect(
      suggestions.every(
        (suggestion) =>
            suggestion.id != 'paneer-wrap' &&
            suggestion.id != 'egg-vegetable-muffin',
      ),
      isTrue,
    );
  });

  test('nutrition estimator totals planned meal ingredients', () {
    const estimator = NutritionEstimator();
    final nutrition = estimator.estimateMeals([
      Meal(
        id: 'one',
        title: 'Apple oats',
        notes: '',
        type: MealType.breakfast,
        date: DateTime.now(),
        prepMinutes: 10,
        ingredients: const ['Apple', 'Rolled oats'],
      ),
    ]);

    expect(nutrition.calories, 227);
    expect(nutrition.proteinGrams, 5.3);
    expect(nutrition.carbohydrateGrams, 47.5);
    expect(nutrition.fatGrams, 3.2);
    expect(nutrition.fiberGrams, 7.6);
  });

  test('daily nutrition model adds nutrient totals', () {
    const first = DailyNutrition(
      calories: 100,
      proteinGrams: 5,
      carbohydrateGrams: 10,
      fatGrams: 2,
      fiberGrams: 3,
    );
    const second = DailyNutrition(
      calories: 50,
      proteinGrams: 2,
      carbohydrateGrams: 5,
      fatGrams: 1,
      fiberGrams: 1,
    );
    final total = first + second;

    expect(total.calories, 150);
    expect(total.proteinGrams, 7);
    expect(total.carbohydrateGrams, 15);
    expect(total.fatGrams, 3);
    expect(total.fiberGrams, 4);
  });

  testWidgets('balanced food plate displays and selects all groups', (
    tester,
  ) async {
    FoodPlateGroup? selected;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: BalancedFoodPlate(onGroupSelected: (group) => selected = group),
        ),
      ),
    );

    expect(find.text('Fruits'), findsOneWidget);
    expect(find.text('Vegetables'), findsOneWidget);
    expect(find.text('Grains'), findsOneWidget);
    expect(find.text('Protein'), findsOneWidget);
    expect(find.text('Dairy or alternatives'), findsOneWidget);

    await tester.ensureVisible(find.widgetWithText(FilterChip, 'Protein'));
    await tester.tap(find.widgetWithText(FilterChip, 'Protein'));
    await tester.pump();
    expect(selected, FoodPlateGroup.protein);
    expect(find.text('Protein'), findsWidgets);
  });

  test('water records persist and calculate daily totals', () async {
    sqfliteFfiInit();
    final database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
    );
    final repository = WaterRepository(database: database);
    await repository.ensureSchema(database);
    await repository.addRecord(date: DateTime(2026, 12, 24, 8), amountMl: 250);
    await repository.addRecord(date: DateTime(2026, 12, 24, 12), amountMl: 350);

    final records = await repository.loadRecords(DateTime(2026, 12, 24));
    expect(records, hasLength(2));
    expect(repository.totalFor(records), 600);
    await database.close();
  });

  test('hydration target persists locally', () async {
    SharedPreferences.setMockInitialValues({});
    final repository = WaterRepository();

    expect(await repository.loadTarget(), 1200);
    await repository.saveTarget(1500);
    expect(await repository.loadTarget(), 1500);
  });

  test('food diary persists add edit and delete', () async {
    sqfliteFfiInit();
    final database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
    );
    final repository = FoodDiaryRepository(database: database);
    await repository.ensureSchema(database);
    final entry = FoodDiaryEntry(
      id: 0,
      title: 'Apple oats',
      quantity: '1 bowl',
      mealType: MealType.breakfast,
      consumedAt: DateTime(2026, 12, 24, 8, 30),
      notes: 'Finished the full bowl',
    );

    final created = await repository.addEntry(entry);
    expect((await repository.loadEntries()).single.title, 'Apple oats');

    final edited = created.copyWith(
      quantity: '3/4 bowl',
      notes: 'Left a little',
    );
    await repository.updateEntry(edited);
    final loaded = await repository.loadEntries();
    expect(loaded.single.quantity, '3/4 bowl');
    expect(loaded.single.notes, 'Left a little');

    await repository.deleteEntry(edited.id);
    expect(await repository.loadEntries(), isEmpty);
    await database.close();
  });

  test('allergy filter excludes matching recipes and lists warnings', () {
    const filter = AllergyFilter();
    const suggestions = SmartSuggestionRepository();
    final allergies = {Allergen.milk, Allergen.egg};
    final matching = filter.matchingRecipes(
      suggestions.allSuggestions,
      allergies,
      (recipe) => recipe.allergens,
    );
    final safe = filter.safeRecipes(
      suggestions.allSuggestions,
      allergies,
      (recipe) => recipe.allergens,
    );

    expect(
      matching.every(
        (recipe) =>
            recipe.allergens.contains(Allergen.milk) ||
            recipe.allergens.contains(Allergen.egg),
      ),
      isTrue,
    );
    expect(
      safe.every(
        (recipe) =>
            !recipe.allergens.contains(Allergen.milk) &&
            !recipe.allergens.contains(Allergen.egg),
      ),
      isTrue,
    );
    expect(
      AllergyFilter.managedAllergens.map((allergen) => allergen.label),
      containsAll([
        'Milk',
        'Peanuts',
        'Tree nuts',
        'Egg',
        'Soy',
        'Wheat',
        'Fish',
        'Shellfish',
      ]),
    );
  });

  test('grocery generator groups weekly ingredients and deduplicates', () {
    const generator = GroceryListGenerator();
    final items = generator.generate([
      Meal(
        id: 'one',
        title: 'Breakfast',
        notes: '',
        type: MealType.breakfast,
        date: DateTime(2026, 12, 21),
        prepMinutes: 10,
        ingredients: const ['Apple', 'Rolled oats', 'Milk'],
      ),
      Meal(
        id: 'two',
        title: 'Lunch',
        notes: '',
        type: MealType.lunch,
        date: DateTime(2026, 12, 22),
        prepMinutes: 15,
        ingredients: const ['Apple', 'Chicken', 'Carrot'],
      ),
    ]);

    expect(items.map((item) => item.id), contains('apple'));
    expect(items.where((item) => item.id == 'apple'), hasLength(1));
    expect(
      items.firstWhere((item) => item.id == 'apple').category,
      GroceryCategory.fruits,
    );
    expect(
      items.firstWhere((item) => item.id == 'chicken').category,
      GroceryCategory.protein,
    );
    expect(
      items.firstWhere((item) => item.id == 'milk').category,
      GroceryCategory.dairy,
    );
  });

  test('shopping checked items persist locally', () async {
    SharedPreferences.setMockInitialValues({});
    const repository = ShoppingListRepository();

    expect(await repository.loadChecked(), isEmpty);
    await repository.toggle('apple');
    expect(await repository.loadChecked(), contains('apple'));
    await repository.toggle('apple');
    expect(await repository.loadChecked(), isEmpty);
  });

  test('favorite recipes persist and catalog search works', () async {
    SharedPreferences.setMockInitialValues({});
    final repository = FavoritesRepository();
    const catalog = RecipeCatalog();

    await repository.toggle('rava-idli');
    expect(await repository.isFavorite('rava-idli'), isTrue);
    expect(
      catalog.search('idli').map((recipe) => recipe.id),
      contains('rava-idli'),
    );

    await repository.toggle('rava-idli');
    expect(await repository.isFavorite('rava-idli'), isFalse);
  });

  test('reminder settings persist locally', () async {
    SharedPreferences.setMockInitialValues({});
    final repository = ReminderSettingsRepository();
    const settings = ReminderSettings(
      mealEnabled: true,
      hydrationEnabled: true,
      mealHour: 7,
      mealMinute: 30,
      hydrationHour: 11,
      hydrationMinute: 15,
    );

    await repository.save(settings);
    final loaded = await repository.load();
    expect(loaded.mealEnabled, isTrue);
    expect(loaded.hydrationEnabled, isTrue);
    expect(loaded.mealHour, 7);
    expect(loaded.mealMinute, 30);
    expect(loaded.hydrationHour, 11);
    expect(loaded.hydrationMinute, 15);
  });

  test('weekly report calculates totals and builds PDF', () async {
    final report = WeeklyReport(
      meals: [
        Meal(
          id: 'one',
          title: 'Idli',
          notes: '',
          type: MealType.breakfast,
          date: DateTime(2026, 12, 21),
          prepMinutes: 20,
          ingredients: const ['Rice', 'Dal'],
          isDone: true,
        ),
        Meal(
          id: 'two',
          title: 'Khichdi',
          notes: '',
          type: MealType.lunch,
          date: DateTime(2026, 12, 22),
          prepMinutes: 30,
          ingredients: const ['Rice', 'Vegetables'],
        ),
      ],
    );

    expect(report.plannedMeals, 2);
    expect(report.completedMeals, 1);
    expect(report.countFor(MealType.breakfast), 1);
    expect(report.uniqueIngredients, 3);
    final pdf = await buildWeeklyReportPdf(report);
    expect(pdf, isNotEmpty);
    expect(pdf.take(4), [0x25, 0x50, 0x44, 0x46]);
  });

  test('settings persist theme and active profile', () async {
    SharedPreferences.setMockInitialValues({});
    final repository = SettingsRepository();

    await repository.saveTheme(AppThemePreference.dark);
    await repository.saveActiveProfile(12);
    final settings = await repository.load();

    expect(settings.theme, AppThemePreference.dark);
    expect(settings.activeProfileId, 12);
  });

  test('data backup exports and restores local data', () async {
    sqfliteFfiInit();
    final database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
    );
    final profiles = ChildProfileRepository(database: database);
    final meals = MealPlanRepository(database: database);
    final diary = FoodDiaryRepository(database: database);
    final water = WaterRepository(database: database);
    await profiles.ensureSchema(database);
    await meals.ensureSchema(database);
    await diary.ensureSchema(database);
    await water.ensureSchema(database);
    final backup = DataBackupRepository(
      profileRepository: profiles,
      mealRepository: meals,
      diaryRepository: diary,
      waterRepository: water,
    );

    await profiles.addProfile(
      name: 'Mia',
      dateOfBirth: DateTime(2020, 5, 10),
      dietaryPreferences: const ['Vegetarian'],
      allergies: const ['Milk'],
    );
    await meals.addMeal(
      Meal(
        id: 'meal-1',
        title: 'Idli',
        notes: '',
        type: MealType.breakfast,
        date: DateTime(2026, 12, 24),
        prepMinutes: 20,
        ingredients: const ['Rice'],
      ),
    );
    await diary.addEntry(
      FoodDiaryEntry(
        id: 0,
        title: 'Idli',
        quantity: '2 pieces',
        mealType: MealType.breakfast,
        consumedAt: DateTime(2026, 12, 24, 8),
        notes: '',
      ),
    );
    await water.addRecord(date: DateTime(2026, 12, 24, 9), amountMl: 250);

    final json = await backup.exportJson();
    await profiles.clearAll();
    await meals.clearAll();
    await diary.clearAll();
    await water.clearAll();
    await backup.restoreJson(json);

    expect((await profiles.loadProfiles()).single.name, 'Mia');
    expect((await meals.loadMeals()).single.title, 'Idli');
    expect((await diary.loadEntries()).single.quantity, '2 pieces');
    expect((await water.loadAllRecords()).single.amountMl, 250);
    await database.close();
  });
}
