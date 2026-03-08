import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../network/dio_client.dart';
import '../../features/users/data/datasources/user_remote_datasource.dart';
import '../../features/users/data/repositories/user_repository_impl.dart';
import '../../features/users/domain/repositories/user_repository.dart';
import '../../features/users/presentation/bloc/user_cubit.dart';

/// Global service locator instance.
/// Gunakan [sl<T>()] untuk mengambil dependency di mana saja.
final sl = GetIt.instance;

void setupInjection() {
  _setupCore();
  _setupUsersFeature();
}

// ── CORE ──────────────────────────────────────────────────────────

void _setupCore() {
  // DioClient: satu instance untuk seluruh app
  sl.registerLazySingleton<DioClient>(() => DioClient());

  // Expose Dio langsung dari DioClient
  sl.registerLazySingleton<Dio>(() => sl<DioClient>().dio);
}

// ── USERS FEATURE ─────────────────────────────────────────────────

void _setupUsersFeature() {
  // Data Sources
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(dio: sl()),
  );

  // Repository (daftarkan sebagai abstract class / interface)
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(remoteDataSource: sl()),
  );

  // Cubit — Factory: instance baru setiap kali dipanggil
  sl.registerFactory<UserCubit>(
    () => UserCubit(repository: sl()),
  );
}
