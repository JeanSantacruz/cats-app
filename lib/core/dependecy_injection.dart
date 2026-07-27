import 'package:cats_app/core/api/api_cat.dart';
import 'package:cats_app/data/datasources/remote_datasources/cats_remote_datasource.dart';
import 'package:cats_app/data/repositories/cats_repository_imp.dart';
import 'package:cats_app/domain/use_cases/get_cats_use_case.dart';
import 'package:get_it/get_it.dart';

var getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton(ApiCat());
  getIt.registerSingleton(getIt<ApiCat>().getDio());
  getIt.registerLazySingleton(() => CatsRemoteDatasource(dio: getIt()));
  getIt.registerLazySingleton(() => CatsRepositoryImp(datasource: getIt<CatsRemoteDatasource>()));
  getIt.registerLazySingleton(() => GetCatsUseCase(repository: getIt<CatsRepositoryImp>()));
  
}
