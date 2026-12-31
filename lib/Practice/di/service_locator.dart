import 'package:dio_with_bloc/Practice/services/api_services.dart';

import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setDependencies() {
  getIt.registerLazySingleton<ApiServices>(() => ApiServices());

  // getIt.registerSingleton<ApiServices>(ApiServices());
  // getIt.registerFactory(() => ApiServices());
}
