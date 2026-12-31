import 'package:dio_with_bloc/Practice/bloc/auth_bloc/auth_event.dart';
import 'package:dio_with_bloc/Practice/bloc/auth_bloc/auth_state.dart';
import 'package:dio_with_bloc/Practice/services/api_services.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final ApiServices apiServices;
  AuthBloc(this.apiServices) : super(AuthInitialState()) {
    on<AuthRequestEvent>((event, emit) async {
      try {
        emit(AuthLoadingState());

        final res = await apiServices.authPostReq(event.authModel);
        print(res.toJson());

        emit(AuthSuccessState(successMsg: 'Success'));
      } catch (e) {
        emit(AuthFailedState(err: e.toString()));
      }
    });
  }
}
