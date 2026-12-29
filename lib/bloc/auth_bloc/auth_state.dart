abstract class AuthState {}

class AuthInitialState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthSuccessState extends AuthState {
  final String successMsg;
  AuthSuccessState({required this.successMsg});
}

class AuthFailedState extends AuthState {
  final String err;
  AuthFailedState({required this.err});
}
