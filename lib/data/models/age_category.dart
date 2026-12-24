enum AgeCategory {
  ages2To3('2–3 years', 2, 3),
  ages4To6('4–6 years', 4, 6),
  ages7To9('7–9 years', 7, 9),
  ages10To12('10–12 years', 10, 12);

  const AgeCategory(this.label, this.minimumAge, this.maximumAge);

  final String label;
  final int minimumAge;
  final int maximumAge;

  static AgeCategory? fromAge(int age) {
    for (final category in values) {
      if (age >= category.minimumAge && age <= category.maximumAge) {
        return category;
      }
    }
    return null;
  }

  List<String> get suggestions {
    return switch (this) {
      AgeCategory.ages2To3 => const [
        'Soft fruit pieces such as banana or ripe pear',
        'Well-cooked vegetables with a gentle texture',
        'Mashed oats, yogurt or soft wholegrain toast',
        'Small portions of tender chicken, beans or lentils',
      ],
      AgeCategory.ages4To6 => const [
        'Colourful fruit and vegetable sticks with a safe texture',
        'Wholegrain sandwiches or pasta with familiar fillings',
        'Egg, beans, tofu or tender fish in child-sized portions',
        'Yogurt, cheese or fortified alternatives with meals',
      ],
      AgeCategory.ages7To9 => const [
        'Balanced plates with grains, vegetables and protein',
        'Fruit, nuts or seeds when age-appropriate and safely prepared',
        'Build-your-own wraps, rice bowls or pasta dishes',
        'Water with meals and varied fruit for snacks',
      ],
      AgeCategory.ages10To12 => const [
        'Balanced meals with wholegrains and varied vegetables',
        'Protein-rich foods such as beans, eggs, fish or lean meats',
        'Fruit, yogurt or wholegrain snacks for active afternoons',
        'Encourage children to help prepare simple meals',
      ],
    };
  }

  String get guidance {
    return switch (this) {
      AgeCategory.ages2To3 =>
        'Offer soft, manageable pieces and supervise meals closely.',
      AgeCategory.ages4To6 =>
        'Offer familiar foods alongside new flavours without pressure.',
      AgeCategory.ages7To9 =>
        'Encourage variety and involve children in choosing foods.',
      AgeCategory.ages10To12 =>
        'Support growing independence with practical meal preparation.',
    };
  }
}
