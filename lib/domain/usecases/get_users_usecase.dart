import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

/// Single-responsibility use case the Bloc calls; keeps the presentation
/// layer decoupled from the repository implementation.
class GetUsersUseCase {
  const GetUsersUseCase(this._repository);

  final UserRepository _repository;

  Future<List<UserEntity>> call({int results = 20, String? seed}) {
    return _repository.getHomeProfiles(results: results, seed: seed);
  }
}
