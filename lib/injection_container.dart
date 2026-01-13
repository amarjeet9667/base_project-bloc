import 'package:base_bloc/core/data/datasources/local_storage.dart';
import 'package:base_bloc/core/network/api_client.dart';
import 'package:base_bloc/core/network/network_info.dart';
import 'package:base_bloc/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:base_bloc/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:base_bloc/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:base_bloc/features/auth/domain/repositories/auth_repository.dart';
import 'package:base_bloc/features/auth/domain/usecases/login_usecase.dart';
import 'package:base_bloc/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:base_bloc/features/home/presentation/cubit/home_cubit.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ==========================
  // 1️⃣ Shared Preferences
  // ==========================
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // ==========================
  // 2️⃣ Core services
  // ==========================
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<Connectivity>(() => Connectivity());
  sl.registerLazySingleton<INetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton<ApiClient>(() => ApiClient(dio: sl()));

  // ==========================
  // 3️⃣ Global Local Storage
  // ==========================
  sl.registerLazySingleton<LocalStorage>(
    () => LocalStorageImpl(sharedPreferences: sl()),
  );

  // ==========================
  // 4️⃣ Data Sources
  // ==========================
  // Remote
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: sl<ApiClient>()),
  );

  // Local (uses global LocalStorage)
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(localStorage: sl()),
  );

  // ==========================
  // 5️⃣ Repositories
  // ==========================
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remote: sl(),
      local: sl(),
      networkInfo: sl(),
    ),
  );

  // ==========================
  // 6️⃣ Use Cases
  // ==========================
  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(sl<AuthRepository>()),
  );

  // ==========================
  // 7️⃣ Cubits
  // ==========================
  sl.registerFactory<AuthCubit>(() => AuthCubit(sl()));
  sl.registerFactory<HomeCubit>(() => HomeCubit(sl())); // HomeCubit can use repo or storage
}
