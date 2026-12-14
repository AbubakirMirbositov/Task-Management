import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/core/utils/hive_service.dart';
import 'package:todo/src/features/main/cubit/main_state.dart';

class MainCubit extends Cubit<MainState> {
  final HiveService hiveService;

  MainCubit(this.hiveService) : super(MainState(hiveService: hiveService));

  void changePage(int page) {
    emit(MainState(index: page, hiveService: hiveService));
  }
}