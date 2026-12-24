import 'package:flutter/material.dart';

import '../../data/models/meal.dart';
import '../../data/models/app_settings.dart';
import '../../data/repositories/child_profile_repository.dart';
import '../../data/repositories/growth_repository.dart';
import '../../data/repositories/food_diary_repository.dart';
import '../../data/repositories/shopping_list_repository.dart';
import '../../data/repositories/water_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../data/repositories/data_backup_repository.dart';
import '../../data/repositories/favorites_repository.dart';
import '../../data/repositories/reminder_settings_repository.dart';
import '../../data/services/notification_service.dart';
import '../meal_plan/meal_plan_controller.dart';
import '../meal_plan/widgets/add_meal_sheet.dart';
import '../profiles/profiles_screen.dart';
import '../diary/food_diary_screen.dart';
import '../hydration/hydration_screen.dart';
import '../favorites/favorites_screen.dart';
import '../reminders/reminder_settings_screen.dart';
import '../reports/weekly_report_screen.dart';
import '../settings/settings_screen.dart';
import 'ideas_screen.dart';
import '../shopping/shopping_screen.dart';
import 'dashboard_screen.dart';
import 'planner_screen.dart';
import 'today_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.controller,
    required this.onLogout,
    required this.childProfileRepository,
    required this.growthRepository,
    required this.foodDiaryRepository,
    required this.waterRepository,
    required this.settingsRepository,
    required this.onThemeChanged,
    super.key,
  });

  final MealPlanController controller;
  final VoidCallback onLogout;
  final ChildProfileRepository childProfileRepository;
  final GrowthRepository growthRepository;
  final FoodDiaryRepository foodDiaryRepository;
  final WaterRepository waterRepository;
  final SettingsRepository settingsRepository;
  final ValueChanged<AppThemePreference> onThemeChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  int? _activeProfileId;
  final _favoritesRepository = FavoritesRepository();
  final _reminderSettingsRepository = ReminderSettingsRepository();
  final _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await widget.settingsRepository.load();
    if (mounted) {
      setState(() => _activeProfileId = settings.activeProfileId);
    }
  }

  Future<void> _addTodayMeal() async {
    final meal = await showAddMealSheet(
      context,
      date: Meal.normalizeDate(DateTime.now()),
    );
    if (meal != null) {
      await widget.controller.addMeal(meal);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (_, _) {
        final controller = widget.controller;
        final titles = [
          'Home',
          'Meals',
          'Planner',
          'Ideas',
          'Hydration',
          'Shopping',
          'Diary',
          'Profile',
        ];

        return Scaffold(
          appBar: AppBar(
            title: Text(
              titles[_selectedIndex],
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            actions: [
              IconButton(
                tooltip: 'Settings',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SettingsScreen(
                      settingsRepository: widget.settingsRepository,
                      profileRepository: widget.childProfileRepository,
                      backupRepository: DataBackupRepository(
                        profileRepository: widget.childProfileRepository,
                        mealRepository: widget.controller.repository,
                        diaryRepository: widget.foodDiaryRepository,
                        waterRepository: widget.waterRepository,
                      ),
                      onThemeChanged: widget.onThemeChanged,
                      onProfileChanged: (profileId) {
                        setState(() => _activeProfileId = profileId);
                      },
                    ),
                  ),
                ),
                icon: const Icon(Icons.settings_outlined),
              ),
              IconButton(
                tooltip: 'Favorite recipes',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => FavoritesScreen(
                      controller: widget.controller,
                      repository: _favoritesRepository,
                    ),
                  ),
                ),
                icon: const Icon(Icons.favorite_outline),
              ),
              IconButton(
                tooltip: 'Reminder settings',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ReminderSettingsScreen(
                      settingsRepository: _reminderSettingsRepository,
                      notificationService: _notificationService,
                    ),
                  ),
                ),
                icon: const Icon(Icons.notifications_outlined),
              ),
              IconButton(
                tooltip: 'Weekly report',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        WeeklyReportScreen(controller: widget.controller),
                  ),
                ),
                icon: const Icon(Icons.assessment_outlined),
              ),
              IconButton(
                tooltip: 'Logout',
                onPressed: widget.onLogout,
                icon: const Icon(Icons.logout),
              ),
            ],
          ),
          body: controller.isLoading
              ? const Center(child: CircularProgressIndicator())
              : Column(
                  children: [
                    if (controller.error != null)
                      MaterialBanner(
                        content: Text(controller.error!),
                        actions: [
                          TextButton(
                            onPressed: controller.clearError,
                            child: const Text('Dismiss'),
                          ),
                        ],
                      ),
                    Expanded(
                      child: IndexedStack(
                        index: _selectedIndex,
                        children: [
                          DashboardScreen(
                            controller: controller,
                            profileRepository: widget.childProfileRepository,
                            profileId: _activeProfileId,
                          ),
                          TodayScreen(controller: controller),
                          PlannerScreen(controller: controller),
                          IdeasScreen(
                            controller: controller,
                            profileRepository: widget.childProfileRepository,
                          ),
                          HydrationScreen(repository: widget.waterRepository),
                          ShoppingScreen(
                            controller: controller,
                            repository: const ShoppingListRepository(),
                          ),
                          FoodDiaryScreen(
                            repository: widget.foodDiaryRepository,
                          ),
                          ProfilesScreen(
                            repository: widget.childProfileRepository,
                            growthRepository: widget.growthRepository,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
          floatingActionButton: _selectedIndex == 1
              ? FloatingActionButton.extended(
                  onPressed: _addTodayMeal,
                  icon: const Icon(Icons.add),
                  label: const Text('Add meal'),
                )
              : null,
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.restaurant_outlined),
                selectedIcon: Icon(Icons.restaurant),
                label: 'Meals',
              ),
              NavigationDestination(
                icon: Icon(Icons.calendar_month_outlined),
                selectedIcon: Icon(Icons.calendar_month),
                label: 'Planner',
              ),
              NavigationDestination(
                icon: Icon(Icons.lightbulb_outline),
                selectedIcon: Icon(Icons.lightbulb),
                label: 'Ideas',
              ),
              NavigationDestination(
                icon: Icon(Icons.water_drop_outlined),
                selectedIcon: Icon(Icons.water_drop),
                label: 'Hydration',
              ),
              NavigationDestination(
                icon: Icon(Icons.shopping_cart_outlined),
                selectedIcon: Icon(Icons.shopping_cart),
                label: 'Shopping',
              ),
              NavigationDestination(
                icon: Icon(Icons.book_outlined),
                selectedIcon: Icon(Icons.book),
                label: 'Diary',
              ),
              NavigationDestination(
                icon: Icon(Icons.people_outline),
                selectedIcon: Icon(Icons.people),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
