import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'package:get_storage/get_storage.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/utils/logger.dart';
import '../../api/endpoints.dart';

class DioInterceptor extends Interceptor {
  final GetStorage _storage = GetStorage();
  final Dio? _refreshDio;
  
  DioInterceptor({Dio? refreshDio}) : _refreshDio = refreshDio;
  
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add auth token if available
    final String? token = _storage.read(AppConfig.authTokenKey);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    
    // Add common headers
    options.headers['Accept'] = 'application/json';
    options.headers['Content-Type'] = 'application/json';
    
    // Log request
    Logger.network(
      method: options.method,
      url: options.uri.toString(),
      headers: options.headers,
      body: options.data,
    );
    
    super.onRequest(options, handler);
  }
  
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Log response
    Logger.network(
      method: response.requestOptions.method,
      url: response.requestOptions.uri.toString(),
      statusCode: response.statusCode,
      response: response.data,
    );
    
    super.onResponse(response, handler);
  }
  
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Log error
    Logger.e(
      'API Error',
      tag: 'DIO',
      error: err,
      stackTrace: err.stackTrace,
    );
    
    // Handle 401 Unauthorized - Try to refresh token
    if (err.response?.statusCode == 401 && 
        !err.requestOptions.path.contains('auth') &&
        _refreshDio != null) {
      try {
        await _refreshToken();
        // Retry the original request
        final retryResponse = await _retry(err.requestOptions);
        return handler.resolve(retryResponse);
      } catch (refreshError) {
        // Refresh failed, logout user
        await _logout();
        Get.offAllNamed('/login');
        return handler.reject(err);
      }
    }
    
    // Handle other errors
    final errorMessage = _getErrorMessage(err);
    final modifiedError = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      error: errorMessage,
      stackTrace: err.stackTrace,
    );
    
    handler.reject(modifiedError);
  }
  
  Future<void> _refreshToken() async {
    final String? refreshToken = _storage.read(AppConfig.refreshTokenKey);
    if (refreshToken == null || refreshToken.isEmpty) {
      throw Exception('No refresh token available');
    }
    
    try {
      final response = await _refreshDio!.post(
        Endpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );
      
      if (response.statusCode == 200 && response.data != null) {
        final String? newToken = response.data['accessToken'] ?? response.data['token'];
        final String? newRefreshToken = response.data['refreshToken'];
        
        if (newToken != null) {
          await _storage.write(AppConfig.authTokenKey, newToken);
        }
        if (newRefreshToken != null) {
          await _storage.write(AppConfig.refreshTokenKey, newRefreshToken);
        }
      } else {
        throw Exception('Failed to refresh token');
      }
    } catch (e) {
      Logger.e('Token refresh failed', tag: 'AUTH', error: e);
      throw e;
    }
  }
  
  Future<Response> _retry(RequestOptions requestOptions) async {
    final String? token = _storage.read(AppConfig.authTokenKey);
    if (token != null && token.isNotEmpty) {
      requestOptions.headers['Authorization'] = 'Bearer $token';
    }
    
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );
    
    return _refreshDio!.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }
  
  Future<void> _logout() async {
    await _storage.remove(AppConfig.authTokenKey);
    await _storage.remove(AppConfig.refreshTokenKey);
    await _storage.remove(AppConfig.userDataKey);
  }
  
  String _getErrorMessage(DioException error) {
    String message = 'An error occurred';
    
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        message = 'Connection timeout. Please check your internet connection.';
        break;
      case DioExceptionType.sendTimeout:
        message = 'Send timeout. Please try again.';
        break;
      case DioExceptionType.receiveTimeout:
        message = 'Receive timeout. Please try again.';
        break;
      case DioExceptionType.badResponse:
        if (error.response != null) {
          final statusCode = error.response!.statusCode;
          final data = error.response!.data;
          
          if (data is Map && data.containsKey('message')) {
            message = data['message'];
          } else {
            switch (statusCode) {
              case 400:
                message = 'Bad request. Please check your input.';
                break;
              case 401:
                message = 'Unauthorized. Please login again.';
                break;
              case 403:
                message = 'Forbidden. You do not have permission.';
                break;
              case 404:
                message = 'Not found.';
                break;
              case 500:
                message = 'Internal server error. Please try again later.';
                break;
              case 503:
                message = 'Service unavailable. Please try again later.';
                break;
              default:
                message = 'Error $statusCode: ${error.message ?? "Unknown error"}';
            }
          }
        }
        break;
      case DioExceptionType.cancel:
        message = 'Request cancelled.';
        break;
      case DioExceptionType.unknown:
        if (error.error != null && error.error.toString().contains('SocketException')) {
          message = 'No internet connection. Please check your network.';
        } else {
          message = error.message ?? 'An unexpected error occurred.';
        }
        break;
      default:
        message = error.message ?? 'An unexpected error occurred.';
    }
    
    return message;
  }
}