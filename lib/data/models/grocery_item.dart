enum GroceryCategory {
  fruits('Fruits'),
  vegetables('Vegetables'),
  grains('Grains'),
  pulses('Pulses'),
  dairy('Dairy'),
  protein('Protein'),
  healthyFats('Healthy fats'),
  other('Other');

  const GroceryCategory(this.label);

  final String label;
}

class GroceryItem {
  const GroceryItem({required this.name, required this.category});

  final String name;
  final GroceryCategory category;

  String get id => name.trim().toLowerCase();
}
