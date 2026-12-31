// import 'package:dio_with_bloc/Practice/bloc/get_bloc/product_event.dart';
// import 'package:dio_with_bloc/Practice/di/service_locator.dart';
// import 'package:dio_with_bloc/Practice/routes/go_route.dart';
// import 'package:dio_with_bloc/Practice/services/api_services.dart';
// import 'package:dio_with_bloc/practice/bloc/auth_bloc/auth_bloc.dart';
// import 'package:dio_with_bloc/practice/bloc/get_bloc/product_bloc.dart';
// import 'package:dio_with_bloc/practice/bloc/post_bloc/post_bloc.dart';
// import 'package:dio_with_bloc/practice/bloc/update_bloc/update_bloc.dart';
// import 'package:dio_with_bloc/feature/auth/bloc/login_bloc.dart';
// import 'package:dio_with_bloc/feature/task/bloc/task_bloc.dart';
// import 'package:dio_with_bloc/feature/task/bloc/task_event.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final api = getIt<ApiServices>();
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(
//           create: (context) => ProductBloc(api)..add(ProductFetchEvent()),
//         ),

//         BlocProvider(create: (context) => PostBloc(api)),
//         BlocProvider(create: (context) => UpdateBloc(api)),
//         BlocProvider(create: (context) => AuthBloc(api)),
//         BlocProvider(create: (context) => LoginBloc()),

//         BlocProvider(create: (context) => TaskBloc()..add(LoadTaskEvent())),
//       ],
//       child: MaterialApp.router(
//         debugShowCheckedModeBanner: false,
//         routerConfig: router,
//       ),
//     );
//   }
// }

import 'package:dio_with_bloc/Practice/clean_archi/core/routes/routes.dart';
import 'package:dio_with_bloc/Practice/clean_archi/core/network/api_client.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/data/datasource/post_remote_datasource.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/data/repositories/post_repositories_impl.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/usecases/create_post_usecase.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/usecases/get_post_usecase.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/presentation/bloc/post_bloc.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/presentation/bloc/post_event.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // final apiClient = ApiClient();
    // final postRemoteDatasource = PostRemoteDatasourceImpl(apiClient);
    // final postRepository = PostRepositoryImpl(postRemoteDatasource);

    final postRepository = PostRepositoryImpl(
      PostRemoteDatasourceImpl(ApiClient()),
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider<PostBloc>(
          create: (_) => PostBloc(
            createPostUsecase: CreatePostUsecase(postRepository),
            getPostsUseCase: GetPostUsecase(postRepository),
          )..add(FetchPostsEvent()),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: Routes.AppRouter,
      ),
    );
  }
}
