import '../entities/user_entity.dart';

/// Contract the domain layer depends on. The data layer provides the
/// concrete implementation (UserRepositoryImpl) that talks to
/// randomuser.me under the hood.
abstract class UserRepository {
  Future<List<UserEntity>> getHomeProfiles({int results, String? seed});
}
