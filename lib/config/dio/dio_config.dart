import 'package:dio/dio.dart';

class DioImpl {
  Future<Response> request({
    required String method,
    required String url,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? data,
    Map<String, String>? headers,
  }) async {
    final dio = Dio();
    
    return await dio.request(
      url,
      options: Options(method: method),
      queryParameters: queryParameters,
      data: data,
    );
  }
}