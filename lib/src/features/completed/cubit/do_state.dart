abstract class CompletedState {}

class CompletedInitial extends CompletedState {}

class CompletedSuccess extends CompletedState {
  final List<dynamic> tasks;

  CompletedSuccess(this.tasks);
}