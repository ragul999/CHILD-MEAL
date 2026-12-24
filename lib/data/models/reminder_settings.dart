class ReminderSettings {
  const ReminderSettings({
    required this.mealEnabled,
    required this.hydrationEnabled,
    required this.mealHour,
    required this.mealMinute,
    required this.hydrationHour,
    required this.hydrationMinute,
  });

  final bool mealEnabled;
  final bool hydrationEnabled;
  final int mealHour;
  final int mealMinute;
  final int hydrationHour;
  final int hydrationMinute;

  ReminderSettings copyWith({
    bool? mealEnabled,
    bool? hydrationEnabled,
    int? mealHour,
    int? mealMinute,
    int? hydrationHour,
    int? hydrationMinute,
  }) {
    return ReminderSettings(
      mealEnabled: mealEnabled ?? this.mealEnabled,
      hydrationEnabled: hydrationEnabled ?? this.hydrationEnabled,
      mealHour: mealHour ?? this.mealHour,
      mealMinute: mealMinute ?? this.mealMinute,
      hydrationHour: hydrationHour ?? this.hydrationHour,
      hydrationMinute: hydrationMinute ?? this.hydrationMinute,
    );
  }
}
