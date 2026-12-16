import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/detail_repository.dart';

part 'detail_cubit.dart';

abstract class DetailState {}

class DetailLoadingState extends DetailState {}

class DetailDeletedState extends DetailState {}

class DetailErrorState extends DetailState {}

class DetailInitialState extends DetailState {}

class DetailUpdatedState extends DetailState {}