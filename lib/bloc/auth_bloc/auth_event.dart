import 'package:dio_with_bloc/model/auth_model.dart';

abstract class AuthEvent {}

class AuthRequestEvent extends AuthEvent {
  final AuthModel authModel;
  AuthRequestEvent({required this.authModel});
}
