part of 'quran_cubit.dart';

@immutable
sealed class QuranState {}

final class QuranInitial extends QuranState {}

final class QuranListLoading extends QuranState {}
final class QuranSuccess extends QuranState {
  final List<ListSurahModel> quranlist;

  QuranSuccess({required this.quranlist});
}
final class QuranListFailed extends QuranState {
  final String error;

  QuranListFailed({required this.error});
}