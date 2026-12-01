class SurahModel {
  final int number;
  final String name;
  final String englishName;
  final String revelationType;
  final int numberOfAyahs;
  final List<AyahModel> ayahs;

  SurahModel({
    required this.number,
    required this.name,
    required this.englishName,
    required this.revelationType,
    required this.numberOfAyahs,
    required this.ayahs,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    var ayahsList = json['ayahs'] as List? ?? [];
    List<AyahModel> parsedAyahs = ayahsList.map((a) => AyahModel.fromJson(a)).toList();

    return SurahModel(
      number: json['number'] ?? 0,
      name: json['name'] ?? '',
      englishName: json['englishName'] ?? '',
      revelationType: json['revelationType'] ?? '',
      numberOfAyahs: json['numberOfAyahs'] ?? parsedAyahs.length,
      ayahs: parsedAyahs,
    );
  }
}

class AyahModel {
  final int number;
  final String text;
  final int numberInSurah;
  final int juz;
  final int page;

  AyahModel({
    required this.number,
    required this.text,
    required this.numberInSurah,
    required this.juz,
    required this.page,
  });

  factory AyahModel.fromJson(Map<String, dynamic> json) {
    return AyahModel(
      number: json['number'] ?? 0,
      text: json['text'] ?? '',
      numberInSurah: json['numberInSurah'] ?? 0,
      juz: json['juz'] ?? 1,
      page: json['page'] ?? 1,
    );
  }
}
