enum Allergen {
  milk('Milk'),
  egg('Egg'),
  peanut('Peanuts'),
  treeNut('Tree nuts'),
  soy('Soy'),
  wheat('Wheat'),
  fish('Fish'),
  shellfish('Shellfish'),
  sesame('Sesame');

  const Allergen(this.label);

  final String label;
}
