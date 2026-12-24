enum FoodCategory {
  fruits('Fruits'),
  vegetables('Vegetables'),
  cereals('Cereals'),
  pulses('Pulses'),
  dairy('Dairy'),
  protein('Protein'),
  healthyFats('Healthy fats');

  const FoodCategory(this.label);

  final String label;
}
