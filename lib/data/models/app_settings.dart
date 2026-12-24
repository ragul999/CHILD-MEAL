enum AppThemePreference { system, light, dark }

class AppSettings {
  const AppSettings({required this.theme, required this.activeProfileId});

  final AppThemePreference theme;
  final int? activeProfileId;

  AppSettings copyWith({AppThemePreference? theme, int? activeProfileId}) {
    return AppSettings(
      theme: theme ?? this.theme,
      activeProfileId: activeProfileId ?? this.activeProfileId,
    );
  }
}
