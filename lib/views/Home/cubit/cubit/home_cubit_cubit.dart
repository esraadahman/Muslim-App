import 'package:bloc/bloc.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:meta/meta.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';
import 'dart:async';
part 'home_cubit_state.dart';

class HomeCubitCubit extends Cubit<HomeCubitState> {
  HomeCubitCubit() : super(HomeCubitInitial()) {
    loadNextPrayer();
  }
  late String text;
  Timer? _timer_Minute;
  final HijriCalendar today = HijriCalendar.now();

  Future<void> loadNextPrayer() async {
    emit(LoadingHomeState());
    text = getDataStore.getLastRead();
    _updateNextPrayer();
    _timer_Minute?.cancel();

    _timer_Minute = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateNextPrayer();
    });
  }

  void _updateNextPrayer() async {
    try {
      final result = await DataRepo.getNextPrayer();
      final now = DateTime.now();
      emit(NextPrayerStateSucces(
        nextPrayerName: result['nextPrayer'] as String,
        remaining: result['timeRemaining'] as Duration,
        now: now,
        today: today,
      ));
    } catch (e) {
      emit(NextPrayerStateFail(errorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _timer_Minute?.cancel();
    return super.close();
  }

  // String getLastRead() {
  //   String text = getDataStore.getLastRead();
  //   return text;
  // }
}
