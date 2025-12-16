part of 'home_cubit_cubit.dart';

@immutable
sealed class HomeCubitState {}

final class HomeCubitInitial extends HomeCubitState {}

class NextPrayerStateSucces extends HomeCubitState {
  final String? nextPrayerName;
  final Duration? remaining;
  final DateTime now;
  final HijriCalendar today;

  NextPrayerStateSucces(
      {required this.nextPrayerName,
      required this.remaining,
      required this.now,
      required this.today});
}

final class LoadingHomeState extends HomeCubitState {}

class NextPrayerStateFail extends HomeCubitState {
  final String errorMessage;

  NextPrayerStateFail({required this.errorMessage});
}
