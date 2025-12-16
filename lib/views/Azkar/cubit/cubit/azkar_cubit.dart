import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';
import 'package:muslim_app/viewmodels/AzkarModel.dart';

part 'azkar_state.dart';

class AzkarCubit extends Cubit<AzkarState> {
  AzkarCubit(bool isSabah) : super(AzkarInitial()) {
    getAzkar(isSabah);
  }

  getAzkar(bool isSabah) async {
    emit(AzkarLoading());
    try {
      final request = await DataRepo.getAzkar(isSabah);
      print(request);
      emit(AzkarSuccess(azkarModel: request.content));
    } catch (e) {
      emit(AzkarFail(errorMessage: e.toString()));
    }
  }
}
