import 'package:dio_with_bloc/task_management/feature/auth/screens/login_screen.dart';
import 'package:dio_with_bloc/task_management/feature/task/screens/task_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  void checkLogin() async {
    final userBox = Hive.box('userBox');

    final email = userBox.get('email');

    await Future.delayed(Duration(seconds: 1));

    if (email != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => TaskScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => BlocLoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
