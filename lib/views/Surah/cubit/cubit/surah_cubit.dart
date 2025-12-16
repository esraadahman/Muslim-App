import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';
import 'package:muslim_app/viewmodels/JuzModel.dart';
import 'package:muslim_app/viewmodels/surah_response.dart';

part 'surah_state.dart';

class SurahCubit extends Cubit<SurahState> {
  SurahCubit() : super(SurahInitial()) ;

  getSurah(
    int id,
  ) async {
    emit(SurahLoading());
    try {
      final response = await DataRepo.getSurah(id);

      emit(SurahSuccess(surahModel: response.data));
    } catch (e) {
      emit(SurahFail(errorMessage: e.toString()));
    }
  }

  getJUZ(int id) async {
    emit(JuzLoading());
    try {
      final response = await DataRepo.getJUZ(id);

      emit(JuzSuccess(juzmodel: response.ayahs));
    } catch (e) {
      emit(JuzFail(errorMessage: e.toString()));
    }
  }
}
