import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';
import 'package:muslim_app/viewmodels/PrayerModel.dart';

part 'pray_time_state.dart';

class PrayTimeCubit extends Cubit<PrayTimeState> {
  PrayTimeCubit() : super(PrayTimeInitial()) {
    getPrayTimes();
  }

  getPrayTimes() async {
    emit(PrayTimeLoading());
    try {
      final timelist = await DataRepo.getAdan();
      final prayers = [
        PrayerItem(name: "Fajr", time: timelist.fajr),
        PrayerItem(name: "Sunrise", time: timelist.sunrise),
        PrayerItem(name: "Dhuhr", time: timelist.dhuhr),
        PrayerItem(name: "Asr", time: timelist.asr),
        PrayerItem(name: "Maghrib", time: timelist.maghrib),
        PrayerItem(name: "Isha", time: timelist.isha),
      ];

      emit(PrayTimeSuccess(prayers: prayers));
    } catch (e) {
      emit(PrayTimeFail(error: e.toString()));
    }
  }
}
