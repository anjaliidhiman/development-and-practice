import 'package:dio_with_bloc/bloc/auth_bloc/auth_bloc.dart';
import 'package:dio_with_bloc/bloc/get_bloc/product_bloc.dart';
import 'package:dio_with_bloc/bloc/get_bloc/product_event.dart';
import 'package:dio_with_bloc/bloc/post_bloc/post_bloc.dart';
import 'package:dio_with_bloc/bloc/update_bloc/update_bloc.dart';
import 'package:dio_with_bloc/routes/go_route.dart';

import 'package:dio_with_bloc/services/api_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ProductBloc(ApiServices())..add(ProductFetchEvent()),
        ),

        BlocProvider(create: (context) => PostBloc(ApiServices())),
        BlocProvider(create: (context) => UpdateBloc(ApiServices())),
        BlocProvider(create: (context) => AuthBloc(ApiServices())),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: router,
      ),
    );
  }
}
