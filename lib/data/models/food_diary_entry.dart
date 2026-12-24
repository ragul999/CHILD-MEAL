import 'meal.dart';

class FoodDiaryEntry {
  const FoodDiaryEntry({
    required this.id,
    required this.title,
    required this.quantity,
    required this.mealType,
    required this.consumedAt,
    required this.notes,
  });

  final int id;
  final String title;
  final String quantity;
  final MealType mealType;
  final DateTime consumedAt;
  final String notes;

  FoodDiaryEntry copyWith({
    int? id,
    String? title,
    String? quantity,
    MealType? mealType,
    DateTime? consumedAt,
    String? notes,
  }) {
    return FoodDiaryEntry(
      id: id ?? this.id,
      title: title ?? this.title,
      quantity: quantity ?? this.quantity,
      mealType: mealType ?? this.mealType,
      consumedAt: consumedAt ?? this.consumedAt,
      notes: notes ?? this.notes,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'title': title,
      'quantity': quantity,
      'meal_type': mealType.name,
      'consumed_at': consumedAt.toIso8601String(),
      'notes': notes,
    };
  }

  factory FoodDiaryEntry.fromMap(Map<String, Object?> map) {
    return FoodDiaryEntry(
      id: map['id'] as int,
      title: map['title'] as String,
      quantity: map['quantity'] as String,
      mealType: MealType.values.byName(map['meal_type'] as String),
      consumedAt: DateTime.parse(map['consumed_at'] as String),
      notes: map['notes'] as String,
    );
  }
}
