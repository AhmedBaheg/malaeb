import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('''
          ========== API REQUEST ==========
          Method: ${options.method}
          URL: ${options.uri}
          Headers: ${options.headers}
          Query: ${options.queryParameters}
          Body: ${options.data}
          =================================
          ''');
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('''
          ========== API RESPONSE ==========
          URL: ${response.requestOptions.uri}
          Status Code: ${response.statusCode}
          Data: ${response.data}
          ==================================
          ''');
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('''
          ========== API ERROR ==========
          URL: ${err.requestOptions.uri}
          Status Code: ${err.response?.statusCode}
          Message: ${err.message}
          Response: ${err.response?.data}
          ===============================
          ''');
    }

    handler.next(err);
  }
}
