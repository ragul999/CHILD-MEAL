class WaterRecord {
  const WaterRecord({
    required this.id,
    required this.date,
    required this.amountMl,
  });

  final int id;
  final DateTime date;
  final int amountMl;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'recorded_at': date.toIso8601String(),
      'amount_ml': amountMl,
    };
  }

  factory WaterRecord.fromMap(Map<String, Object?> map) {
    return WaterRecord(
      id: map['id'] as int,
      date: DateTime.parse(map['recorded_at'] as String),
      amountMl: map['amount_ml'] as int,
    );
  }
}
