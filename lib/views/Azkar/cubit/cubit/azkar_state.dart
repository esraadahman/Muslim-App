part of 'azkar_cubit.dart';

@immutable
sealed class AzkarState {}

final class AzkarInitial extends AzkarState {}

final class AzkarLoading extends AzkarState {}

final class AzkarSuccess extends AzkarState {
  final List<ZekrModel> azkarModel;

  AzkarSuccess({required this.azkarModel});
}

final class AzkarFail extends AzkarState {
  final String errorMessage;

  AzkarFail({required this.errorMessage});
}
