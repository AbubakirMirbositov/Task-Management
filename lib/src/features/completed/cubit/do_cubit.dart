import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/core/utils/hive_service.dart';
import 'package:todo/src/features/completed/cubit/do_state.dart';

class CompletedCubit extends Cubit<CompletedState> {
  final HiveService hiveService;

  CompletedCubit(this.hiveService) : super(CompletedInitial());

  void getCompletedTasks() {
    emit(CompletedSuccess(hiveService.finish.values.toList()));
  }

  Future<void> removeTask(dynamic key) async {
    await hiveService.finish.delete(key);
    getCompletedTasks();
  }
}