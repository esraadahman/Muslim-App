part of 'pray_time_cubit.dart';

@immutable
sealed class PrayTimeState {}

final class PrayTimeInitial extends PrayTimeState {}
final class PrayTimeLoading extends PrayTimeState {}
final class PrayTimeSuccess extends PrayTimeState {
 final List<PrayerItem> prayers;
  PrayTimeSuccess({required this.prayers});
}
final class PrayTimeFail extends PrayTimeState {
  final String error;
  PrayTimeFail({required this.error});
}