import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Features - Auth
import 'package:doctor_hunt/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:doctor_hunt/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:doctor_hunt/features/auth/data/auth_repository_impl.dart';
import 'package:doctor_hunt/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctor_hunt/features/auth/domain/usecases/login_usecase.dart';
import 'package:doctor_hunt/features/auth/domain/usecases/register_usecase.dart';
import 'package:doctor_hunt/features/auth/domain/usecases/logout_usecase.dart';
import 'package:doctor_hunt/features/auth/presentation/cubit/auth_cubit.dart';

// Core - Theme
import 'package:doctor_hunt/core/theme/theme_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Auth
  // Cubit
  sl.registerFactory(
    () => AuthCubit(
      loginUseCase: sl(),
      registerUseCase: sl(),
      logoutUseCase: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sl(), sl()),
  );

  //! Core - Theme
  sl.registerLazySingleton(() => ThemeCubit(sl()));

  //! Core
  // Dio
  sl.registerLazySingleton(
    () => Dio(
      BaseOptions(
        baseUrl: 'https://api.example.com', // TODO: Update with actual API URL
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    ),
  );

  // Hive
  await Hive.initFlutter();
  sl.registerLazySingleton<Box>(() => Hive.box('appBox'));

  // SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
}
