import '../../data/models/allergen.dart';

class AllergyFilter {
  const AllergyFilter();

  static const managedAllergens = <Allergen>[
    Allergen.milk,
    Allergen.peanut,
    Allergen.treeNut,
    Allergen.egg,
    Allergen.soy,
    Allergen.wheat,
    Allergen.fish,
    Allergen.shellfish,
  ];

  List<T> safeRecipes<T>(
    List<T> recipes,
    Set<Allergen> allergies,
    List<Allergen> Function(T) allergensFor,
  ) {
    return recipes
        .where(
          (recipe) =>
              matchingAllergens(recipe, allergies, allergensFor).isEmpty,
        )
        .toList();
  }

  List<T> matchingRecipes<T>(
    List<T> recipes,
    Set<Allergen> allergies,
    List<Allergen> Function(T) allergensFor,
  ) {
    return recipes
        .where(
          (recipe) =>
              matchingAllergens(recipe, allergies, allergensFor).isNotEmpty,
        )
        .toList();
  }

  List<Allergen> matchingAllergens<T>(
    T recipe,
    Set<Allergen> allergies,
    List<Allergen> Function(T) allergensFor,
  ) {
    return allergensFor(
      recipe,
    ).where((allergen) => allergies.contains(allergen)).toList();
  }
}
