import 'package:dio/dio.dart';

import 'api_exception.dart';

class ApiErrorHandler {
  ApiErrorHandler._();

  static ApiException handle(Object error) {
    if (error is ApiException) return error;

    if (error is DioException) {
      return _handleDioError(error);
    }

    return const ApiException(message: 'حدث خطأ غير متوقع، حاول مرة أخرى.');
  }

  static ApiException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(message: 'انتهت مهلة الاتصال بالسيرفر.');

      case DioExceptionType.sendTimeout:
        return const ApiException(message: 'انتهت مهلة إرسال البيانات.');

      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: 'السيرفر استغرق وقتاً طويلاً للاستجابة.',
        );

      case DioExceptionType.transformTimeout:
        return const ApiException(
          message: 'انتهت مهلة معالجة استجابة السيرفر.',
        );

      case DioExceptionType.badCertificate:
        return const ApiException(
          message: 'تعذر التحقق من شهادة الاتصال الآمن.',
        );

      case DioExceptionType.connectionError:
        return const ApiException(
          message: 'تأكد من اتصالك بالإنترنت وحاول مرة أخرى.',
        );

      case DioExceptionType.cancel:
        return const ApiException(message: 'تم إلغاء الطلب.');

      case DioExceptionType.badResponse:
        return _handleStatusCode(error.response);

      case DioExceptionType.unknown:
        return const ApiException(message: 'حدث خطأ أثناء الاتصال بالخادم.');
    }
  }

  static ApiException _handleStatusCode(Response? response) {
    final statusCode = response?.statusCode;
    final serverMessage = _extractMessage(response?.data);

    String message;

    switch (statusCode) {
      case 400:
        message = serverMessage ?? 'البيانات المرسلة غير صحيحة.';
        break;

      case 401:
        message = serverMessage ?? 'يجب تسجيل الدخول مرة أخرى.';
        break;

      case 403:
        message = serverMessage ?? 'ليس لديك صلاحية لتنفيذ هذا الإجراء.';
        break;

      case 404:
        message = serverMessage ?? 'البيانات المطلوبة غير موجودة.';
        break;

      case 409:
        message = serverMessage ?? 'يوجد تعارض في البيانات.';
        break;

      case 422:
        message = serverMessage ?? 'يرجى مراجعة البيانات المدخلة.';
        break;

      case 429:
        message = serverMessage ?? 'عدد الطلبات كبير، حاول لاحقاً.';
        break;

      case 500:
        message = 'حدث خطأ داخلي في السيرفر.';
        break;

      case 502:
      case 503:
      case 504:
        message = 'السيرفر غير متاح حالياً، حاول لاحقاً.';
        break;

      default:
        message = serverMessage ?? 'حدث خطأ أثناء تنفيذ الطلب.';
    }

    return ApiException(message: message, statusCode: statusCode);
  }

  static String? _extractMessage(dynamic data) {
    if (data is! Map) return null;

    final message = data['message'] ?? data['error'] ?? data['detail'];

    if (message is String && message.trim().isNotEmpty) {
      return message;
    }

    return null;
  }
}
