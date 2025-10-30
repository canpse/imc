class ImcRecord {
  final int? id;
  final double imc;
  final String classification;
  final String date;

  ImcRecord({
    this.id,
    required this.imc,
    required this.classification,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'imc': imc,
      'classification': classification,
      'date': date,
    };
  }

  factory ImcRecord.fromMap(Map<String, dynamic> map) {
    return ImcRecord(
      id: map['id'] as int?,
      imc: map['imc'] as double,
      classification: map['classification'] as String,
      date: map['date'] as String,
    );
  }
}