import 'package:dio_with_bloc/app/app.dart';
import 'package:dio_with_bloc/di/service_locator.dart';
import 'package:flutter/material.dart';

void main() {
  setDependencies();
  runApp(MyApp());
}
