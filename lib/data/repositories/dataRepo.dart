import 'dart:convert';
import 'package:adhan/adhan.dart';
import 'package:http/http.dart' as http;
import 'package:muslim_app/Core/Hive/hive_constants.dart';
import 'package:muslim_app/viewmodels/AzkarModel.dart';
import 'package:muslim_app/viewmodels/JuzModel.dart';
import 'package:muslim_app/viewmodels/PrayerModel.dart';
import 'package:muslim_app/viewmodels/list_surah_response.dart';
import 'package:muslim_app/viewmodels/surah_response.dart';

class DataRepo {
  static final _now = DateTime.now();

  static final _coordinates = Coordinates(30.0444, 31.2357); // Cairo
  static final _params = CalculationMethod.egyptian.getParameters();
  // static Future<PrayerModel> getAdan() async {
  //   final date = DateTime.now();
  //   final dateformat =
  //       "${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year.toString().padLeft(2, '0')}";

  //   final url = Uri.parse(
  //       "https://api.aladhan.com/v1/timingsByCity/$dateformat?city=cairo&country=egypt&method=8");

  //   final response = await http.get(
  //     url,
  //     headers: {
  //       'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)',
  //     },
  //   );
  //   print("API call: $url");
  //   print("Status code: ${response.statusCode}");
  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     //   final timings = data['data']['timings'] as Map<String, dynamic>;
  //     // print(data);
  //     return PrayerModel.fromJson(data['data']['timings']);
  //   } else {
  //     throw Exception("Failed to fetch prayer times");
  //   }
  // }
  static Future<PrayerModel> getAdan(
      {CalculationMethod method = CalculationMethod.egyptian}) async {
    final prayerTimes = PrayerTimes.today(_coordinates, _params);

    print("  prayerTime ${DataRepo.to12Hour(prayerTimes.fajr.toString())}");
    return PrayerModel(
        fajr: DataRepo.to12Hour(prayerTimes.fajr.toString()),
        sunrise: DataRepo.to12Hour(prayerTimes.sunrise.toString()),
        dhuhr: DataRepo.to12Hour(prayerTimes.dhuhr.toString()),
        asr: DataRepo.to12Hour(prayerTimes.asr.toString()),
        //     sunnset: prayerTimes.asr.toString(),
        maghrib: DataRepo.to12Hour(prayerTimes.maghrib.toString()),
        isha: DataRepo.to12Hour(prayerTimes.isha.toString()));
  }

  static String to12Hour(String time) {
    // Remove anything after space (EET, etc.)
    final cleanTime = time.split(' ').last;

    final parts = cleanTime.split(':');
    final hour24 = int.parse(parts[0]);
    final minute = parts[1];

    final hour12 = hour24 == 0
        ? 12
        : hour24 > 12
            ? hour24 - 12
            : hour24;

    final amPm = hour24 >= 12 ? 'PM' : 'AM';

    return '$hour12:$minute $amPm';
  }

  /// Get next prayer and remaining time
  static Map<String, dynamic> getNextPrayer() {
    // Today's prayers
    final todayPrayers = PrayerTimes.today(_coordinates, _params);
    final nextPrayer = todayPrayers.nextPrayer();

    //  If there is a next prayer today
    if (nextPrayer != Prayer.none) {
      final nextTime = todayPrayers.timeForPrayer(nextPrayer)!;

      return {
        'nextPrayer': nextPrayer.name,
        'timeRemaining': nextTime.difference(_now),
      };
    }

    //  After Isha → Tomorrow Fajr
    final tomorrow = _now.add(const Duration(days: 1));
    final tomorrowPrayers = PrayerTimes(
      _coordinates,
      DateComponents.from(tomorrow),
      _params,
    );

    final fajrTime = tomorrowPrayers.fajr;

//    print("Next prayer tomorrow: fajr");

    return {
      'nextPrayer': 'Fajr',
      'timeRemaining': fajrTime.difference(_now),
    };
  }

  // get Surah
  static Future<SurahResponse> getSurah(int id) async {
    final response =
        await http.get(Uri.parse('https://api.alquran.cloud/v1/surah/$id'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return SurahResponse.fromJson(data);
    } else {
      throw Exception('Failed to load Surah');
    }
  }

  static Future<ListSurahResponse> getQuranList() async {
    final response =
        await http.get(Uri.parse('https://api.alquran.cloud/v1/surah'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return ListSurahResponse.fromJson(data);
    } else {
      throw Exception('Failed to load Quran list');
    }
  }

  // https://api.alquran.cloud/v1/juz/12/quran-uthmani

  static Future<JuzModel> getJUZ(int juzid) async {
    final response = await http.get(
        Uri.parse('https://api.alquran.cloud/v1/juz/$juzid/quran-uthmani'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      //    print(data);
      return JuzModel.fromJson(data['data']);
    } else {
      throw Exception('Failed to load Quran list');
    }
  }

// Azkar
// https://ahegazy.github.io/muslimKit/json/azkar_massa.json
// https://ahegazy.github.io/muslimKit/json/azkar_sabah.json
  static Future<AzkarModel> getAzkar(bool isSabah) async {
    final String url = isSabah
        ? "https://ahegazy.github.io/muslimKit/json/azkar_sabah.json"
        : "https://ahegazy.github.io/muslimKit/json/azkar_massa.json";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      //  print(data);
      return AzkarModel.fromJson(data);
    } else {
      throw Exception('Failed to load Quran list');
    }
  }
}

class getDataStore {
  static final hive = HiveConstants();
  static Map<String, int> getTasbihList() {
    try {
      final data = hive.getData("tasbih_list");

      return Map<String, int>.from(data ?? {});
    } catch (e) {
      throw Exception("Error retrieving Tasbih list: $e");
    }
  }

  static String getLastRead() {
    try {
      final data = hive.getData("LastRead");

      return data;
    } catch (e) {
      throw Exception("Error retrieving Last Read: $e");
    }
  }

  static void UpdateLastRead(String UpdateLastRead) {
    try {
      hive.saveData("LastRead", UpdateLastRead);
    } catch (e) {
      throw Exception("Error retrieving Last Read: $e");
    }
  }

  static Future<void> saveTasbihList(Map<String, int> map) async {
    await hive.saveData("tasbih_list", map);
  }

  static String addTasbih(String tasbihText) {
    try {
      final map = getTasbihList();

      // prevent duplicates
      if (map.containsKey(tasbihText)) return "Tasbih already exists";

      map[tasbihText] = 0;

      getDataStore.saveTasbihList(map);
      return "Tasbih added successfully";
    } catch (e) {
      return "Error adding Tasbih: $e";
    }
  }

  static String resetTasbih(String tasbihText) {
    try {
      final map = getTasbihList();

      // check if tasbih exists
      if (!map.containsKey(tasbihText)) {
        return "Tasbih not found";
      }

      // reset count to zero
      map[tasbihText] = 0;

      // save updated map
      getDataStore.saveTasbihList(map);

      return "Tasbih count has been reset";
    } catch (e) {
      return "Error resetting Tasbih: $e";
    }
  }

  static String changeCountOfTasbih(String tasbihText, int count) {
    try {
      final map = getTasbihList();

      // check if tasbih exists
      if (!map.containsKey(tasbihText)) {
        return "Tasbih not found";
      }

      // reset count to zero
      map[tasbihText] = count;

      // save updated map
      getDataStore.saveTasbihList(map);

      return "Tasbih count has been updated";
    } catch (e) {
      return "Error resetting Tasbih: $e";
    }
  }

  static Future<void> deleteTasbih(String tasbihText) async {
    final map = getTasbihList();

    if (!map.containsKey(tasbihText)) return;

    map.remove(tasbihText);

    await saveTasbihList(map);
  }

  static Future<void> editTasbihName(
    String oldName,
    String newName,
  ) async {
    final map = getTasbihList();

    // prevent errors
    if (!map.containsKey(oldName)) return;
    if (map.containsKey(newName)) return;

    final count = map[oldName]!;

    map.remove(oldName);
    map[newName] = count;

    await saveTasbihList(map);
  }
}
