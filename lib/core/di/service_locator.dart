import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../../data/datasources/user_remote_data_source.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/get_users_usecase.dart';

final GetIt sl = GetIt.instance;

/// Wires Clean Architecture layers together: core -> data -> domain.
/// Called once from main() before runApp.
void setupServiceLocator() {
  // Core
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // Data
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(sl()),
  );

  // Domain
  sl.registerLazySingleton<GetUsersUseCase>(
    () => GetUsersUseCase(sl()),
  );
}
