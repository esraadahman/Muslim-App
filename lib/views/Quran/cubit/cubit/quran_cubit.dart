import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';
import 'package:muslim_app/viewmodels/list_surah_response.dart';

part 'quran_state.dart';

class QuranCubit extends Cubit<QuranState> {
  QuranCubit() : super(QuranInitial()) {
    getQuranList();
  }

  getQuranList() async {
    emit(QuranListLoading());
    try {
      final quranlist = await DataRepo.getQuranList();
      emit(QuranSuccess(quranlist: quranlist.data));
    } catch (e) {
      emit(QuranListFailed(error: e.toString()));
    }
  }
}
