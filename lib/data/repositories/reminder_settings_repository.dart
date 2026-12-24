import 'package:shared_preferences/shared_preferences.dart';

import '../models/reminder_settings.dart';

class ReminderSettingsRepository {
  static const _mealEnabled = 'reminder.meal_enabled';
  static const _hydrationEnabled = 'reminder.hydration_enabled';
  static const _mealHour = 'reminder.meal_hour';
  static const _mealMinute = 'reminder.meal_minute';
  static const _hydrationHour = 'reminder.hydration_hour';
  static const _hydrationMinute = 'reminder.hydration_minute';

  Future<ReminderSettings> load() async {
    final preferences = await SharedPreferences.getInstance();
    return ReminderSettings(
      mealEnabled: preferences.getBool(_mealEnabled) ?? false,
      hydrationEnabled: preferences.getBool(_hydrationEnabled) ?? false,
      mealHour: preferences.getInt(_mealHour) ?? 8,
      mealMinute: preferences.getInt(_mealMinute) ?? 0,
      hydrationHour: preferences.getInt(_hydrationHour) ?? 10,
      hydrationMinute: preferences.getInt(_hydrationMinute) ?? 0,
    );
  }

  Future<void> save(ReminderSettings settings) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await Future.wait([
      preferences.setBool(_mealEnabled, settings.mealEnabled),
      preferences.setBool(_hydrationEnabled, settings.hydrationEnabled),
      preferences.setInt(_mealHour, settings.mealHour),
      preferences.setInt(_mealMinute, settings.mealMinute),
      preferences.setInt(_hydrationHour, settings.hydrationHour),
      preferences.setInt(_hydrationMinute, settings.hydrationMinute),
    ]);
    if (saved.any((value) => !value)) {
      throw StateError('Reminder settings could not be saved.');
    }
  }
}
