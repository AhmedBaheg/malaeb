import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:malaeb/core/error/api_error_handler.dart';
import 'package:malaeb/core/network/api_interceptor.dart';

class ApiService {
  late final Dio dio;

  ApiService({required String baseUrl}) {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );
    if (kDebugMode) {
      dio.interceptors.add(ApiInterceptor());
    }
  }

  // Centralized Error Handling
  Future<Response<T>> handleRequest<T>(
    Future<Response<T>> Function() request,
  ) async {
    try {
      return await request();
    } catch (error) {
      throw ApiErrorHandler.handle(error);
    }
  }

  // GET
  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) {
    return handleRequest(
      () => dio.get(endpoint, queryParameters: queryParameters),
    );
  }

  // POST
  Future<Response> post(String endpoint, {dynamic data}) {
    return handleRequest(() => dio.post(endpoint, data: data));
  }

  // PUT
  Future<Response> put(String endpoint, {dynamic data}) {
    return handleRequest(() => dio.put(endpoint, data: data));
  }

  // PATCH
  Future<Response> patch(String endpoint, {dynamic data}) {
    return handleRequest(() => dio.patch(endpoint, data: data));
  }

  // DELETE
  Future<Response> delete(String endpoint, {dynamic data}) {
    return handleRequest(() => dio.delete(endpoint, data: data));
  }

  // UPLOAD
  Future<Response> upload(String endpoint, {required FormData formData}) {
    return handleRequest(() => dio.post(endpoint, data: formData));
  }

  // Update Token
  void updateToken(String? token) {
    if (token == null || token.isEmpty) {
      dio.options.headers.remove('Authorization');
    } else {
      dio.options.headers['Authorization'] = 'Bearer $token';
    }
  }
}
