abstract class PostState {}

class PostInitialState extends PostState {}

class PostLoadingState extends PostState {}

class PostAddedState extends PostState {}

class PostAddedSuccessState extends PostState {
  final String successMsg;
  PostAddedSuccessState({required this.successMsg});
}

class PostFailedState extends PostState {
  final String err;
  PostFailedState({required this.err});
}
