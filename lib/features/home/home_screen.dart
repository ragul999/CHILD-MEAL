import 'package:flutter/material.dart';

import '../../data/models/meal.dart';
import '../meal_plan/meal_plan_controller.dart';
import '../meal_plan/widgets/add_meal_sheet.dart';
import 'ideas_screen.dart';
import 'planner_screen.dart';
import 'today_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.controller,
    required this.onLogout,
    super.key,
  });

  final MealPlanController controller;
  final VoidCallback onLogout;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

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
        final titles = ['Today', 'Planner', 'Ideas'];

        return Scaffold(
          appBar: AppBar(
            title: Text(
              titles[_selectedIndex],
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            actions: [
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
                          TodayScreen(controller: controller),
                          PlannerScreen(controller: controller),
                          IdeasScreen(controller: controller),
                        ],
                      ),
                    ),
                  ],
                ),
          floatingActionButton: _selectedIndex == 0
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
                icon: Icon(Icons.today_outlined),
                selectedIcon: Icon(Icons.today),
                label: 'Today',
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
            ],
          ),
        );
      },
    );
  }
}
