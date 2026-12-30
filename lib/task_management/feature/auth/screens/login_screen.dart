import 'package:dio_with_bloc/task_management/commons/widgets/custom_textfield.dart';
import 'package:dio_with_bloc/task_management/feature/auth/bloc/login_bloc.dart';
import 'package:dio_with_bloc/task_management/feature/auth/bloc/login_events.dart';
import 'package:dio_with_bloc/task_management/feature/auth/bloc/login_state.dart';
import 'package:dio_with_bloc/task_management/feature/task/screens/task_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class BlocLoginScreen extends StatelessWidget {
  BlocLoginScreen({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loginBloc = BlocProvider.of<LoginBloc>(context);
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
          child: BlocConsumer<LoginBloc, LoginState>(
            bloc: loginBloc,
            builder: (context, state) {
              if (state is LoadingLoginState) {
                return Center(child: CircularProgressIndicator());
              }

              return Column(
                children: [
                  const SizedBox(height: 30),
                  Icon(Icons.lock_open, size: 60, color: Colors.grey),
                  const SizedBox(height: 15),
                  CustomTextfield(
                    controller: emailController,
                    hintText: 'Enter Email',
                  ),
                  const SizedBox(height: 15),
                  CustomTextfield(
                    controller: passwordController,
                    hintText: 'Enter Password',
                    obscureText: true,
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 10,
                        ),
                      ),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          loginBloc.add(
                            LoggedInEvent(
                              email: emailController.text,
                              password: passwordController.text,
                            ),
                          );
                        }
                      },
                      child: Text('Login', style: TextStyle(fontSize: 17)),
                    ),
                  ),
                ],
              );
            },
            listener: (context, state) async {
              if (state is FailerLoginState) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.err)));
              }
              if (state is SuceessLoginState) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.msg)));
                await Future.delayed(Duration(seconds: 1));
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => TaskScreen()),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
