import 'package:flutter/material.dart';

enum MealType {
  breakfast('Breakfast', Icons.wb_sunny_outlined),
  morningSnack('Morning snack', Icons.cookie_outlined),
  lunch('Lunch', Icons.lunch_dining_outlined),
  eveningSnack('Evening snack', Icons.cookie_outlined),
  dinner('Dinner', Icons.dinner_dining_outlined),
  snack('Snack', Icons.cookie_outlined);

  const MealType(this.label, this.icon);

  final String label;
  final IconData icon;
}

class Meal {
  const Meal({
    required this.id,
    required this.title,
    required this.notes,
    required this.type,
    required this.date,
    required this.prepMinutes,
    required this.ingredients,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String notes;
  final MealType type;
  final DateTime date;
  final int prepMinutes;
  final List<String> ingredients;
  final bool isDone;

  Meal copyWith({
    String? title,
    String? notes,
    MealType? type,
    DateTime? date,
    int? prepMinutes,
    List<String>? ingredients,
    bool? isDone,
  }) {
    return Meal(
      id: id,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      type: type ?? this.type,
      date: date ?? this.date,
      prepMinutes: prepMinutes ?? this.prepMinutes,
      ingredients: ingredients ?? this.ingredients,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'title': title,
      'notes': notes,
      'type': type.name,
      'date': date.toIso8601String(),
      'prepMinutes': prepMinutes,
      'ingredients': ingredients,
      'isDone': isDone,
    };
  }

  factory Meal.fromJson(Map<String, Object?> json) {
    return Meal(
      id: json['id'] as String,
      title: json['title'] as String,
      notes: json['notes'] as String,
      type: MealType.values.byName(json['type'] as String),
      date: DateTime.parse(json['date'] as String),
      prepMinutes: json['prepMinutes'] as int,
      ingredients: (json['ingredients'] as List<Object?>)
          .map((item) => item as String)
          .toList(),
      isDone: json['isDone'] as bool,
    );
  }

  static DateTime normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static bool isSameDate(DateTime left, DateTime right) {
    return left.year == right.year &&
        left.month == right.month &&
        left.day == right.day;
  }
}
