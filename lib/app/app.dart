import 'package:dio_with_bloc/bloc/auth_bloc/auth_bloc.dart';
import 'package:dio_with_bloc/bloc/get_bloc/product_bloc.dart';
import 'package:dio_with_bloc/bloc/get_bloc/product_event.dart';
import 'package:dio_with_bloc/bloc/post_bloc/post_bloc.dart';
import 'package:dio_with_bloc/bloc/update_bloc/update_bloc.dart';
import 'package:dio_with_bloc/di/service_locator.dart';
import 'package:dio_with_bloc/routes/go_route.dart';

import 'package:dio_with_bloc/services/api_services.dart';
import 'package:dio_with_bloc/task_management/feature/auth/bloc/login_bloc.dart';
import 'package:dio_with_bloc/task_management/feature/task/bloc/task_bloc.dart';
import 'package:dio_with_bloc/task_management/feature/task/bloc/task_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final api = getIt<ApiServices>();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ProductBloc(api)..add(ProductFetchEvent()),
        ),

        BlocProvider(create: (context) => PostBloc(api)),
        BlocProvider(create: (context) => UpdateBloc(api)),
        BlocProvider(create: (context) => AuthBloc(api)),
        BlocProvider(create: (context) => LoginBloc()),

        BlocProvider(create: (context) => TaskBloc()..add(LoadTaskEvent())),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: router,
      ),
    );
  }
}
