import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/core/utils/hive_service.dart';
import '../repository/home_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.repository, this.hiveService) : super(HomeInitial());

  final HomeRepository repository;
  final HiveService hiveService;
  List<dynamic> tasks = [];

  Future<void> getTasks() async {
    if (tasks.isEmpty) emit(HomeLoading());

    try {
      tasks = await repository.getTasks();
      if (isClosed) return;
      emit(HomeSuccess(tasks));
    } catch (e) {
      if (isClosed) return;
      emit(HomeError('Could not load tasks. Check your internet.'));
    }
  }

  Future<void> addTask(Map<String, String> task) async {
    try {
      await repository.addTask(task);
      await getTasks();
    } catch (e) {
      if (isClosed) return;
      emit(HomeError('Could not add task.'));
    }
  }

  Future<void> toggleTask(dynamic key, Map task) async {
    if (hiveService.finish.containsKey(key)) {
      await hiveService.finish.delete(key);
    } else {
      await hiveService.finish.put(key, task);
    }
    if (isClosed) return;
    emit(HomeSuccess(tasks));
  }
}