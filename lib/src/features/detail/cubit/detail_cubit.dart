part of 'detail_state.dart';

class DetailCubit extends Cubit<DetailState> {
  DetailCubit() : super(DetailInitialState());

  Future<void> delete(String id) async {
    emit(DetailLoadingState());
    try {
      await DetailRepository.delete(id);
      emit(DetailDeletedState());
    } catch (e) {
      emit(DetailErrorState());
    }
  }

  Future<void> put(String id, Map<String, dynamic> data) async {
    emit(DetailLoadingState());
    try {
      await DetailRepository.put(id, data);
      emit(DetailUpdatedState());
    } catch (e) {
      emit(DetailErrorState());
    }
  }
}