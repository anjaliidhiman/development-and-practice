abstract class UpdateState {}

class UpdateInitialState extends UpdateState {}

class UpdateLoadingState extends UpdateState {}

class UpdateSuccessState extends UpdateState {
  final String successMsg;
  UpdateSuccessState({required this.successMsg});
}

class UpdateFailedState extends UpdateState {
  final String err;
  UpdateFailedState({required this.err});
}
