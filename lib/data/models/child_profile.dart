import 'age_category.dart';

class ChildProfile {
  const ChildProfile({
    required this.id,
    required this.name,
    required this.dateOfBirth,
    required this.dietaryPreferences,
    required this.allergies,
    this.imagePath,
  });

  final int id;
  final String name;
  final DateTime dateOfBirth;
  final List<String> dietaryPreferences;
  final List<String> allergies;
  final String? imagePath;

  int get age {
    final now = DateTime.now();
    var age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }

  AgeCategory? get ageCategory => AgeCategory.fromAge(age);

  ChildProfile copyWith({
    String? name,
    DateTime? dateOfBirth,
    List<String>? dietaryPreferences,
    List<String>? allergies,
    String? imagePath,
  }) {
    return ChildProfile(
      id: id,
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
      allergies: allergies ?? this.allergies,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'date_of_birth': dateOfBirth.toIso8601String(),
      'dietary_preferences': dietaryPreferences.join('|'),
      'allergies': allergies.join('|'),
      'image_path': imagePath,
    };
  }

  factory ChildProfile.fromMap(Map<String, Object?> map) {
    return ChildProfile(
      id: map['id'] as int,
      name: map['name'] as String,
      dateOfBirth: DateTime.parse(map['date_of_birth'] as String),
      dietaryPreferences: _split(map['dietary_preferences'] as String?),
      allergies: _split(map['allergies'] as String?),
      imagePath: map['image_path'] as String?,
    );
  }

  static List<String> _split(String? value) {
    if (value == null || value.isEmpty) {
      return const [];
    }
    return value.split('|');
  }
}
