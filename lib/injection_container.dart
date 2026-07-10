import 'package:flutter_practice/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_practice/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_practice/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_practice/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_practice/features/auth/domain/usecases/check_auth_usecase.dart';
import 'package:flutter_practice/features/auth/domain/usecases/get_currentuser_usecase.dart';
import 'package:flutter_practice/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_practice/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutter_practice/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future init() async {
  sl.registerFactory(
    () => AuthBloc(
      loginUsecase: sl(),
      logoutUsecase: sl(),
      getCurrentuserUsecase: sl(),
      checkAuthUsecase: sl(),
    ),
  );

  sl.registerLazySingleton(() => LoginUsecase(repository: sl()));
  sl.registerLazySingleton(() => LogoutUsecase(repository: sl()));
  sl.registerLazySingleton(() => GetCurrentuserUsecase(repository: sl()));
  sl.registerLazySingleton(() => CheckAuthUsecase(repository: sl()));

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDatasource: sl(),
      authLocalDatasource: sl(),
    ),
  );

  sl.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(),
  );
  sl.registerLazySingleton<AuthLocalDatasource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  );

  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
}
