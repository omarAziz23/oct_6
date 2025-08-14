import 'package:dio/dio.dart';

class ApiService {
  final Dio dio;

  ApiService(this.dio);

  Future<dynamic> get({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await dio.get(endpoint, queryParameters: queryParameters);
    return response.data;
  }

  Future<dynamic> post({
    required String endpoint,
    required dynamic data,
    String? customToken,
    Map<String, String>? extraHeaders,
    String? customBaseUrl,
    Map<String, dynamic>? queryParameters,
  }) async {
    final String baseUrl = customBaseUrl ?? dio.options.baseUrl;
    final String url = baseUrl + endpoint;

    final headers = <String, String>{};

    if (customToken != null) {
      headers['Token'] = customToken;
    }

    if (extraHeaders != null) {
      headers.addAll(extraHeaders);
    }

    final response = await dio.post(
      url,
      data: data,
      options: Options(
        headers: headers.isNotEmpty ? headers : null,
      ),
      queryParameters: queryParameters,
    );

    return response.data;
  }

  Future<dynamic> put({
    required String endpoint,
    dynamic queryParameters,
    dynamic data,
  }) async {
    final response = await dio.put(endpoint, queryParameters: queryParameters, data: data);
    return response.data;
  }

  Future<dynamic> delete({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await dio.delete(endpoint, queryParameters: queryParameters);
    return response.data;
  }
}
