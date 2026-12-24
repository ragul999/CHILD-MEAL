class DailyNutrition {
  const DailyNutrition({
    required this.calories,
    required this.proteinGrams,
    required this.carbohydrateGrams,
    required this.fatGrams,
    required this.fiberGrams,
  });

  final double calories;
  final double proteinGrams;
  final double carbohydrateGrams;
  final double fatGrams;
  final double fiberGrams;

  DailyNutrition operator +(DailyNutrition other) {
    return DailyNutrition(
      calories: calories + other.calories,
      proteinGrams: proteinGrams + other.proteinGrams,
      carbohydrateGrams: carbohydrateGrams + other.carbohydrateGrams,
      fatGrams: fatGrams + other.fatGrams,
      fiberGrams: fiberGrams + other.fiberGrams,
    );
  }
}
