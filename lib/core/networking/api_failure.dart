import 'dart:io';
import 'package:dio/dio.dart';

/// Base class for all failures.
abstract class Failure {
  final String errorMessage;
  const Failure(this.errorMessage);
}

/// Handles failures coming from server responses.
class ServerFailure extends Failure {
  const ServerFailure(super.errorMessage);

  // Error message constants.
  static const _connectionTimeoutMsg = 'انتهت مهلة الاتصال بالخادم. يرجى التحقق من اتصالك بالإنترنت.';
  static const _sendTimeoutMsg = 'انتهت مهلة إرسال الطلب. يرجى المحاولة مرة أخرى.';
  static const _receiveTimeoutMsg = 'انتهت مهلة استلام الاستجابة. يرجى المحاولة لاحقًا.';
  static const _badCertificateMsg = 'شهادة الأمان غير صالحة.';
  static const _cancelMsg = 'تم إلغاء الطلب. يرجى المحاولة مرة أخرى.';
  static const _connectionErrorMsg = 'فشل الاتصال بالشبكة. يرجى التحقق من اتصالك بالإنترنت.';
  static const _unknownErrorMsg = 'حدث خطأ غير متوقع.';
  static const _noInternetMsg = 'لا يوجد اتصال بالإنترنت.';
  static const _badRequestDefaultMsg = 'بيانات الطلب غير صحيحة.';
  static const _unauthorizedMsg = 'يتطلب تسجيل الدخول.';
  static const _forbiddenMsg = 'تم رفض الوصول.';
  static const _notFoundMsg = 'المورد غير موجود.';
  static const _requestTimeoutMsg = 'انتهت مهلة الطلب.';
  static const _internalErrorMsg = 'خطأ داخلي في الخادم.';
  static const _serviceUnavailableMsg = 'الخدمة غير متاحة حاليًا.';

  /// Constructs a [ServerFailure] from a DioException.
  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return const ServerFailure(_connectionTimeoutMsg);
      case DioExceptionType.sendTimeout:
        return const ServerFailure(_sendTimeoutMsg);
      case DioExceptionType.receiveTimeout:
        return const ServerFailure(_receiveTimeoutMsg);
      case DioExceptionType.badCertificate:
        return const ServerFailure(_badCertificateMsg);
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioException.response?.statusCode ?? 500,
          dioException.response?.data,
        );
      case DioExceptionType.cancel:
        return const ServerFailure(_cancelMsg);
      case DioExceptionType.connectionError:
        return const ServerFailure(_connectionErrorMsg);
      case DioExceptionType.unknown:
        if (_isNetworkError(dioException)) {
          return const ServerFailure(_noInternetMsg);
        }
        return const ServerFailure(_unknownErrorMsg);
    }
  }

  /// Constructs a [ServerFailure] based on the HTTP [statusCode] and [responseData].
  factory ServerFailure.fromResponse(int statusCode, dynamic responseData) {
    final message = _parseResponseMessage(responseData);

    switch (statusCode) {
      case 400:
        return ServerFailure(message ?? _badRequestDefaultMsg);
      case 401:
        return ServerFailure(message ?? _unauthorizedMsg);
      case 403:
        return ServerFailure(message ?? _forbiddenMsg);
      case 404:
        return const ServerFailure(_notFoundMsg);
      case 408:
        return const ServerFailure(_requestTimeoutMsg);
      case 500:
        return const ServerFailure(_internalErrorMsg);
      case 503:
        return const ServerFailure(_serviceUnavailableMsg);
      default:
        return ServerFailure('فشل الطلب برمز الحالة $statusCode.');
    }
  }

  /// Parses the response data to extract an error message.
  static String? _parseResponseMessage(dynamic responseData) {
    if (responseData == null) return null;

    // If responseData is a non-empty string, use it directly.
    if (responseData is String && responseData.isNotEmpty) {
      return responseData;
    }

    // If responseData is a Map, try to extract known keys.
    if (responseData is Map<String, dynamic>) {
      // Check nested errors first
      final nested = _parseNestedErrors(responseData);
      if (nested != null && nested.isNotEmpty) return nested;

      final message = _extractMessage(responseData);
      if (message != null && message.isNotEmpty) return message;
    }

    // If responseData is a non-empty list, use its first element.
    if (responseData is List && responseData.isNotEmpty) {
      return responseData.first.toString();
    }

    return null;
  }

  /// Extracts an error message from the map using known keys.
  static String? _extractMessage(Map<String, dynamic> responseData) {
    // Try "message" field first, then "data" if message is empty.
    String message = responseData['message']?.toString() ?? '';
    if (message.isEmpty && responseData['data'] != null) {
      message = responseData['data'].toString();
    }
    // Check for the specific error code and replace it.
    if (message == 'NotClientCourseEnroll') {
      message = 'لم يتم التسجيل في الكورس';
    }
    return message.isNotEmpty ? message : null;
  }

  /// Attempts to parse nested errors from the response data.
  static String? _parseNestedErrors(Map<String, dynamic> responseData) {
    final errors = responseData['errors'];

    if (errors is List && errors.isNotEmpty) {
      final firstError = errors.first;
      if (firstError is Map && firstError.containsKey('value')) {
        final value = firstError['value'];
        if (value is String && value.isNotEmpty) {
          return value;
        }
      }
      return firstError.toString();
    }

    return null;
  }

  /// Checks if the DioException is caused by a network error.
  static bool _isNetworkError(DioException dioException) {
    return dioException.error is SocketException || (dioException.message?.contains('SocketException') ?? false);
  }
}