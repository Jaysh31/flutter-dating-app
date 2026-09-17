import 'package:dio/dio.dart';
import 'network_exceptions.dart';

/// Thin wrapper around Dio so data sources never talk to Dio directly.
/// Keeps networking concerns (timeouts, error mapping) in one place.
class ApiClient {
  ApiClient({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 15),
                receiveTimeout: const Duration(seconds: 15),
              ),
            );

  final Dio _dio;

  Future<Map<String, dynamic>> getJson(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        url,
        queryParameters: queryParameters,
      );
      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300 &&
          response.data != null) {
        return response.data!;
      }
      throw ServerException(
        'Unexpected response (${response.statusCode})',
      );
    } on DioException catch (e) {
      throw NetworkExceptionMapper.fromDioException(e);
    }
  }
}
