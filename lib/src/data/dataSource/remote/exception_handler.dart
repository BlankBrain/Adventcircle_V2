import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import '../../../core/utils/logger.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;
  final StackTrace? stackTrace;
  
  ApiException({
    required this.message,
    this.statusCode,
    this.data,
    this.stackTrace,
  });
  
  @override
  String toString() => message;
}

class NetworkException extends ApiException {
  NetworkException({String? message}) 
      : super(
          message: message ?? 'No internet connection. Please check your network.',
        );
}

class TimeoutException extends ApiException {
  TimeoutException({String? message}) 
      : super(
          message: message ?? 'Request timeout. Please try again.',
        );
}

class UnauthorizedException extends ApiException {
  UnauthorizedException({String? message}) 
      : super(
          message: message ?? 'Unauthorized. Please login again.',
          statusCode: 401,
        );
}

class ForbiddenException extends ApiException {
  ForbiddenException({String? message}) 
      : super(
          message: message ?? 'Access forbidden. You do not have permission.',
          statusCode: 403,
        );
}

class NotFoundException extends ApiException {
  NotFoundException({String? message}) 
      : super(
          message: message ?? 'Resource not found.',
          statusCode: 404,
        );
}

class BadRequestException extends ApiException {
  BadRequestException({String? message, dynamic data}) 
      : super(
          message: message ?? 'Bad request. Please check your input.',
          statusCode: 400,
          data: data,
        );
}

class ServerException extends ApiException {
  ServerException({String? message}) 
      : super(
          message: message ?? 'Server error. Please try again later.',
          statusCode: 500,
        );
}

class ExceptionHandler {
  static ApiException handleError(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    } else if (error is ApiException) {
      return error;
    } else {
      return ApiException(
        message: error.toString(),
        stackTrace: StackTrace.current,
      );
    }
  }
  
  static ApiException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException();
        
      case DioExceptionType.badResponse:
        return _handleResponseError(error.response);
        
      case DioExceptionType.cancel:
        return ApiException(message: 'Request cancelled');
        
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        if (error.error != null && error.error.toString().contains('SocketException')) {
          return NetworkException();
        }
        return ApiException(
          message: error.message ?? 'An unexpected error occurred',
          stackTrace: error.stackTrace,
        );
        
      default:
        return ApiException(
          message: error.message ?? 'An unexpected error occurred',
          stackTrace: error.stackTrace,
        );
    }
  }
  
  static ApiException _handleResponseError(Response? response) {
    if (response == null) {
      return ApiException(message: 'No response from server');
    }
    
    final statusCode = response.statusCode;
    final data = response.data;
    String? message;
    
    // Try to extract message from response
    if (data is Map) {
      message = data['message'] ?? data['error'];
    } else if (data is String) {
      message = data;
    }
    
    switch (statusCode) {
      case 400:
        return BadRequestException(message: message, data: data);
      case 401:
        return UnauthorizedException(message: message);
      case 403:
        return ForbiddenException(message: message);
      case 404:
        return NotFoundException(message: message);
      case 500:
      case 502:
      case 503:
        return ServerException(message: message);
      default:
        return ApiException(
          message: message ?? 'Error $statusCode',
          statusCode: statusCode,
          data: data,
        );
    }
  }
  
  static void showError(dynamic error) {
    final apiError = handleError(error);
    Logger.e(apiError.message, tag: 'API_ERROR', stackTrace: apiError.stackTrace);
    
    Get.snackbar(
      'Error',
      apiError.message,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
    );
  }
  
  static Future<T?> handleApiCall<T>(Future<T> Function() apiCall) async {
    try {
      return await apiCall();
    } catch (error) {
      showError(error);
      return null;
    }
  }
}