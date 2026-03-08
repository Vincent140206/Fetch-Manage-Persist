import 'package:dio/dio.dart';

import '../../services/local_storage_service.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await LocalStorageService.getToken();

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Token expired — bersihkan session
      await LocalStorageService.clearSession();

      // TODO: Navigasi ke login via navigatorKey
      // navigatorKey.currentState?.pushNamedAndRemoveUntil('/login', (_) => false);
    }
    handler.next(err);
  }
}
