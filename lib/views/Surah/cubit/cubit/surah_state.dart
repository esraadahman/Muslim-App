part of 'surah_cubit.dart';

@immutable
sealed class SurahState {}

final class SurahInitial extends SurahState {}

final class SurahLoading extends SurahState {}

final class SurahSuccess extends SurahState {
  final SurahModel surahModel;

  SurahSuccess({required this.surahModel});
}

final class SurahFail extends SurahState {
  final String errorMessage;

  SurahFail({required this.errorMessage});
}

final class JuzLoading extends SurahState {}

final class JuzSuccess extends SurahState {
  final List<Ayah_JUZ_Model> juzmodel;

  JuzSuccess({required this.juzmodel});
}

final class JuzFail extends SurahState {
  final String errorMessage;

  JuzFail({required this.errorMessage});
}