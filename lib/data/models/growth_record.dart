class GrowthRecord {
  const GrowthRecord({
    required this.id,
    required this.childId,
    required this.date,
    required this.heightCm,
    required this.weightKg,
  });

  final int id;
  final int childId;
  final DateTime date;
  final double heightCm;
  final double weightKg;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'child_id': childId,
      'recorded_at': date.toIso8601String(),
      'height_cm': heightCm,
      'weight_kg': weightKg,
    };
  }

  factory GrowthRecord.fromMap(Map<String, Object?> map) {
    return GrowthRecord(
      id: map['id'] as int,
      childId: map['child_id'] as int,
      date: DateTime.parse(map['recorded_at'] as String),
      heightCm: (map['height_cm'] as num).toDouble(),
      weightKg: (map['weight_kg'] as num).toDouble(),
    );
  }
}
