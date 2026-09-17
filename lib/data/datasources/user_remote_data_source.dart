import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> fetchUsers({int results, String? seed});
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  UserRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<UserModel>> fetchUsers({
    int results = ApiConstants.defaultResultCount,
    String? seed,
  }) async {
    final json = await _apiClient.getJson(
      ApiConstants.baseUrl,
      queryParameters: {
        'results': results,
        if (seed != null) 'seed': seed,
      },
    );

    final list = (json['results'] as List<dynamic>? ?? [])
        .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }
}
