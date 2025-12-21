part of 'tasbih_cubit.dart';

@immutable
sealed class TasbihState {}

final class TasbihInitial extends TasbihState {}

final class TasbihLoadingList extends TasbihState {}
final class TasbihLoadingSingle extends TasbihState {}
final class TasbihSuccess extends TasbihState {
  final Map<String, int> tasbihList;
  TasbihSuccess(this.tasbihList);
}

final class TasbihFail extends TasbihState {
  final String error;
  TasbihFail(this.error);
}

final class TasbihAddedSuccess extends TasbihState {
  final String message;
  TasbihAddedSuccess(this.message);
}

final class TasbihResetSuccess extends TasbihState {
  final String message;

  TasbihResetSuccess({required this.message});
}
