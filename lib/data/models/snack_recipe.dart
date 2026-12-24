class SnackRecipe {
  const SnackRecipe({
    required this.id,
    required this.name,
    required this.description,
    required this.ingredients,
    required this.instructions,
    required this.prepMinutes,
    required this.servings,
    this.isHomemade = true,
  });

  final String id;
  final String name;
  final String description;
  final List<String> ingredients;
  final List<String> instructions;
  final int prepMinutes;
  final int servings;
  final bool isHomemade;

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'ingredients': ingredients,
      'instructions': instructions,
      'prepMinutes': prepMinutes,
      'servings': servings,
      'isHomemade': isHomemade,
    };
  }

  factory SnackRecipe.fromJson(Map<String, Object?> json) {
    return SnackRecipe(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      ingredients: (json['ingredients'] as List<Object?>)
          .map((item) => item as String)
          .toList(),
      instructions: (json['instructions'] as List<Object?>)
          .map((item) => item as String)
          .toList(),
      prepMinutes: json['prepMinutes'] as int,
      servings: json['servings'] as int,
      isHomemade: json['isHomemade'] as bool,
    );
  }
}
