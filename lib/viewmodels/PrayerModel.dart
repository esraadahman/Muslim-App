import 'package:muslim_app/data/repositories/dataRepo.dart';

class PrayerModel {
  final String fajr;
  final String sunrise;
  final String dhuhr;
  final String asr;
  // final String sunnset;
  final String maghrib;
  final String isha;

  PrayerModel({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    //   required this.sunnset,
    required this.maghrib,
    required this.isha,
  });

  factory PrayerModel.fromJson(Map<String, dynamic> json) {
    return PrayerModel(
      fajr: json["Fajr"],
      sunrise: json["Sunrise"],
      dhuhr: json["Dhuhr"],
      asr: json["Asr"],
      //   sunnset: DataRepo.to12Hour(json["Sunset"]),
      maghrib: json["Maghrib"],
      isha: json["Isha"],
    );
  }

  Map<String, String> toMap() {
    return {
      "Fajr": fajr,
      "Sunrise": sunrise,
      "Dhuhr": dhuhr,
      "Asr": asr,
      //   "Sunset": sunnset,
      "Maghrib": maghrib,
      "Isha": isha,
    };
  }
}

// for ui
class PrayerItem {
  final String name;
  final String time;

  PrayerItem({
    required this.name,
    required this.time,
  });
}
