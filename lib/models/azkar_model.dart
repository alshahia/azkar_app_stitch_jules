class Azkar {
  final int id;
  final String category;
  final String arabicText;
  final String translation;
  final String reference;
  final int repetitions;

  Azkar({
    required this.id,
    required this.category,
    required this.arabicText,
    required this.translation,
    required this.reference,
    required this.repetitions,
  });

  factory Azkar.fromJson(Map<String, dynamic> json) {
    return Azkar(
      id: json['id'],
      category: json['category'],
      arabicText: json['arabicText'],
      translation: json['translation'],
      reference: json['reference'],
      repetitions: json['repetitions'],
    );
  }
}
