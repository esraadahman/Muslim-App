class AzkarModel {
  final String title;
  final List<ZekrModel> content;

  AzkarModel({
    required this.title,
    required this.content,
  });

  factory AzkarModel.fromJson(Map<String, dynamic> json) {
    return AzkarModel(
      title: json['title'] ?? '',
      content: (json['content'] as List<dynamic>)
          .map((e) => ZekrModel.fromJson(e))
          .toList(),
    );
  }
}
class ZekrModel {
  final String zekr;
  final int repeat;
  final String bless;

  ZekrModel({
    required this.zekr,
    required this.repeat,
    required this.bless,
  });

  factory ZekrModel.fromJson(Map<String, dynamic> json) {
    return ZekrModel(
      zekr: json['zekr'] ?? '',
      repeat: json['repeat'] ?? 1,
      bless: json['bless'] ?? '',
    );
  }
}
