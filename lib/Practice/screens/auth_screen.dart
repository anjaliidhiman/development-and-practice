import 'package:dio_with_bloc/Practice/bloc/auth_bloc/auth_event.dart';
import 'package:dio_with_bloc/Practice/bloc/auth_bloc/auth_state.dart';
import 'package:dio_with_bloc/Practice/model/auth_model.dart';
import 'package:dio_with_bloc/practice/bloc/auth_bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthScreen extends StatelessWidget {
  AuthScreen({super.key});

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authBloc = BlocProvider.of<AuthBloc>(context);
    return Scaffold(
      body: BlocBuilder<AuthBloc, AuthState>(
        bloc: authBloc,
        builder: (context, state) {
          if (state is AuthLoadingState) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is AuthSuccessState) {
            return Center(child: Text(state.successMsg.toString()));
          }

          if (state is AuthFailedState) {
            return Center(child: Text(state.err));
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 40),
            child: Column(
              children: [
                TextFormField(
                  controller: usernameController,
                  decoration: InputDecoration(labelText: 'Username'),
                ),

                const SizedBox(height: 20),
                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(labelText: 'Password'),
                ),

                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    authBloc.add(
                      AuthRequestEvent(
                        authModel: AuthModel(
                          username: usernameController.text.trim(),
                          password: passwordController.text.trim(),
                        ),
                      ),
                    );
                  },
                  child: Text('Auth Req'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
