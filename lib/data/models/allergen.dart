enum Allergen {
  milk('Milk'),
  egg('Egg'),
  peanut('Peanut'),
  treeNut('Tree nut'),
  soy('Soy'),
  wheat('Wheat'),
  fish('Fish'),
  shellfish('Shellfish'),
  sesame('Sesame');

  const Allergen(this.label);

  final String label;
}
