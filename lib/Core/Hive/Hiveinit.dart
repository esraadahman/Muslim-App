import 'package:muslim_app/Core/Hive/hive_constants.dart';
import 'package:muslim_app/Core/constants/Lists.dart';

Future<void> initTasbihList() async {
  final hive = HiveConstants();

  final existingList = hive.getData("tasbih_list");
  final LastRead = hive.getData("LastRead");

  if (existingList == null) {
    await hive.saveData("tasbih_list", tasbihList);
  }
  if (LastRead == null) {
    await hive.saveData("LastRead", "Juz 1");
  }
}
