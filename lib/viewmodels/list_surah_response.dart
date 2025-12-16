class ListSurahResponse {
  final int code;
  final String status;
  final List<ListSurahModel> data;

  ListSurahResponse({
    required this.code,
    required this.status,
    required this.data,
  });

  factory ListSurahResponse.fromJson(Map<String, dynamic> json) {
    return ListSurahResponse(
      code: json['code'],
      status: json['status'],
      data: (json['data'] as List)
          .map((e) => ListSurahModel.fromJson(e))
          .toList(),
    );
  }
}

class ListSurahModel {
  final int number;
  final String name; // Arabic
  final String englishName;
  final String englishNameTranslation;
  final int numberOfAyahs;
  final String revelationType;

  ListSurahModel({
    required this.number,
    required this.name,
    required this.englishName,
    required this.englishNameTranslation,
    required this.numberOfAyahs,
    required this.revelationType,
  });

  factory ListSurahModel.fromJson(Map<String, dynamic> json) {
    return ListSurahModel(
      number: json['number'],
      name: json['name'],
      englishName: json['englishName'],
      englishNameTranslation: json['englishNameTranslation'],
      numberOfAyahs: json['numberOfAyahs'],
      revelationType: json['revelationType'],
    );
  }
}
