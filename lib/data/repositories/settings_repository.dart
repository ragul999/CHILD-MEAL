import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_settings.dart';

class SettingsRepository {
  static const _themeKey = 'settings.theme';
  static const _activeProfileKey = 'settings.active_profile_id';

  Future<AppSettings> load() async {
    final preferences = await SharedPreferences.getInstance();
    final themeName = preferences.getString(_themeKey);
    final theme = AppThemePreference.values.firstWhere(
      (value) => value.name == themeName,
      orElse: () => AppThemePreference.system,
    );
    return AppSettings(
      theme: theme,
      activeProfileId: preferences.getInt(_activeProfileKey),
    );
  }

  Future<void> saveTheme(AppThemePreference theme) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(_themeKey, theme.name);
    if (!saved) {
      throw StateError('Theme setting could not be saved.');
    }
  }

  Future<void> saveActiveProfile(int? profileId) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = profileId == null
        ? await preferences.remove(_activeProfileKey)
        : await preferences.setInt(_activeProfileKey, profileId);
    if (!saved) {
      throw StateError('Active profile could not be saved.');
    }
  }
}
