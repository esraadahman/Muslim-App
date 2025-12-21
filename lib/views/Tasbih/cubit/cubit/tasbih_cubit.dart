import 'package:bloc/bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:meta/meta.dart';
import 'package:muslim_app/Core/Hive/hive_constants.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';

part 'tasbih_state.dart';

class TasbihCubit extends Cubit<TasbihState> {
  TasbihCubit() : super(TasbihInitial()) {
    getTasbihLsit();
  }

  getTasbihLsit() {
    try {
      emit(TasbihLoadingList());
      final tasbihList = getDataStore.getTasbihList();

      if (tasbihList.isNotEmpty) {
        emit(TasbihSuccess(tasbihList));
      } else {
        emit(TasbihFail("No Tasbihs found"));
      }
    } catch (e) {
      emit(TasbihFail(e.toString()));
    }
  }

  AddToTasbihLsit(String tasbihText) {
    final message = getDataStore.addTasbih(tasbihText);
    final updatedList = getDataStore.getTasbihList();
    //  emit message state for snackbar/dialog
    emit(TasbihAddedSuccess(message));
    //  update UI
    emit(TasbihSuccess(updatedList));
  }

  RestTasbihLsit(String tasbihText) {
    emit(TasbihLoadingSingle());
    final message = getDataStore.resetTasbih(tasbihText);
    //  final updatedList = getDataStore.getTasbihList();

    emit(TasbihResetSuccess(message: message));
//    emit(TasbihSuccess(updatedList));
  }

  ChangeCountOfTasbih(String tasbihText, int count) async {
    emit(TasbihLoadingSingle());
    final message = getDataStore.changeCountOfTasbih(tasbihText, count);
   // final updatedList = getDataStore.getTasbihList();

  //  emit(TasbihResetSuccess(message: message));
  //  emit(TasbihSuccess(updatedList));
  }

  RemoveTasbih(String tasbihText) async {
    emit(TasbihLoadingSingle());
    final message = await getDataStore.deleteTasbih(tasbihText);
    // final updatedList = getDataStore.getTasbihList();

    emit(TasbihResetSuccess(message: "This Tasbih has Removed Successfully"));
    // emit(TasbihSuccess(updatedList));
  }
}
