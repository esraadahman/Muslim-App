class JuzModel {
  final int number;
  final List<Ayah_JUZ_Model> ayahs;

  JuzModel({
    required this.number,
    required this.ayahs,
  });

  factory JuzModel.fromJson(Map<String, dynamic> json) {
    return JuzModel(
      number: json['number'],
      ayahs: (json['ayahs'] as List)
          .map((e) => Ayah_JUZ_Model.fromJson(e))
          .toList(),
    );
  }
}

class Ayah_JUZ_Model {
  final int number;
  final String text;
  final int numberInSurah;
  final int juz;
  final int page;
  final bool sajda;
  final Surah_JUZ_Model surah;

  Ayah_JUZ_Model({
    required this.number,
    required this.text,
    required this.numberInSurah,
    required this.juz,
    required this.page,
    required this.sajda,
    required this.surah,
  });

  factory Ayah_JUZ_Model.fromJson(Map<String, dynamic> json) {
    return Ayah_JUZ_Model(
      number: json['number'],
      text: json['text'],
      numberInSurah: json['numberInSurah'],
      juz: json['juz'],
      page: json['page'],
      sajda: json['sajda'] is bool ? json['sajda'] : false,
      surah: Surah_JUZ_Model.fromJson(json['surah']),
    );
  }
}

class Surah_JUZ_Model {
  final int number;
  final String name;
  final String englishName;
  final String revelationType;
  final int numberOfAyahs;

  Surah_JUZ_Model({
    required this.number,
    required this.name,
    required this.englishName,
    required this.revelationType,
    required this.numberOfAyahs,
  });

  factory Surah_JUZ_Model.fromJson(Map<String, dynamic> json) {
    return Surah_JUZ_Model(
      number: json['number'],
      name: json['name'],
      englishName: json['englishName'],
      revelationType: json['revelationType'],
      numberOfAyahs: json['numberOfAyahs'],
    );
  }
}
