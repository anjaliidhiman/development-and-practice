import 'package:dio_with_bloc/app/app.dart';
import 'package:dio_with_bloc/di/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  await Hive.openBox('userBox');
  await Hive.openBox('taskBox');
  setDependencies();
  runApp(MyApp());
}
