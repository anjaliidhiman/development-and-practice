import 'package:clean_architecture/core/di/app_dependency.dart';
import 'package:clean_architecture/core/routes/app_routes.dart';
import 'package:clean_architecture/features/presentation/bloc/task_bloc.dart';
import 'package:clean_architecture/features/presentation/bloc/task_events.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('taskBox');

  await setupDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<TaskBloc>()..add(TaskLoadedEvent()),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Create Task',
        routerConfig: AppRoutes.routes,
      ),
    );
  }
}
