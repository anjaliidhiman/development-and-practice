import 'package:clean_architecture/features/data/datasource/local_datasource.dart';
import 'package:clean_architecture/features/data/repo/task_repo_imp.dart';
import 'package:clean_architecture/features/domain/usecases/create_task_usecase.dart';
import 'package:clean_architecture/features/domain/usecases/load_tasks_usecase.dart';
import 'package:clean_architecture/features/presentation/bloc/task_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  getIt.registerLazySingleton<Box>(() => Hive.box('taskBox'));

  getIt.registerLazySingleton<TaskLocalDatasource>(
    () => TaskLocalDatasourceImpl(getIt<Box>()),
  );

  getIt.registerLazySingleton<TaskRepoImp>(
    () => TaskRepoImp(getIt<TaskLocalDatasource>()),
  );

  getIt.registerLazySingleton<CreateTaskUsecase>(
    () => CreateTaskUsecase(getIt<TaskRepoImp>()),
  );

  getIt.registerLazySingleton<LoadTasksUsecase>(
    () => LoadTasksUsecase(getIt<TaskRepoImp>()),
  );

  getIt.registerFactory<TaskBloc>(
    () => TaskBloc(getIt<CreateTaskUsecase>(), getIt<LoadTasksUsecase>()),
  );
}
