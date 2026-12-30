import 'package:dio_with_bloc/task_management/feature/auth/bloc/login_events.dart';
import 'package:dio_with_bloc/task_management/feature/auth/bloc/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce/hive.dart';

class LoginBloc extends Bloc<LoginEvents, LoginState> {
  LoginBloc() : super(InitialLoginState()) {
    on<LoggedInEvent>((event, emit) async {
      emit(LoadingLoginState());

      await Future.delayed(Duration(seconds: 1));

      if (event.email == 'anjali@gmail.com' && event.password == '123456') {
        final userbox = Hive.box('userBox');
        await userbox.put('email', event.email);

        emit(SuceessLoginState(msg: 'Sucessfully LoggIn'));
      } else {
        emit(FailerLoginState(err: 'InValid!!'));
      }
    });
  }
}
