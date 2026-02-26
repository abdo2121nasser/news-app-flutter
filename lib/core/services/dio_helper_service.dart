import 'package:dio/dio.dart';
import 'package:p_132/core/utils/api_constants.dart';

class DioHelperService {
  static Dio? _dio;

  static init() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        // sendTimeout: Duration(seconds: 30),
        // receiveTimeout: Duration(seconds: 30),
        // connectTimeout: Duration(seconds: 60),
        receiveDataWhenStatusError: true,
      ),
    );
  }

 static Future<Response> get({
    required String endPoint,
    Map<String, dynamic>? query,
  }) async {
    return await _dio!.get(endPoint, queryParameters: query);
  }
}
