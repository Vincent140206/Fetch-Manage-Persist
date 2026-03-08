import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class AppLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('┌── REQUEST ─────────────────────────────');
      debugPrint('│ [${options.method}] ${options.uri}');
      debugPrint('│ Headers: ${options.headers}');
      if (options.data != null) debugPrint('│ Body: ${options.data}');
      debugPrint('└────────────────────────────────────────');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      final preview = response.data.toString();
      final truncated = preview.length > 300
          ? '${preview.substring(0, 300)}...'
          : preview;
      debugPrint('┌── RESPONSE ────────────────────────────');
      debugPrint('│ Status: ${response.statusCode}');
      debugPrint('│ Data: $truncated');
      debugPrint('└────────────────────────────────────────');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('┌── ERROR ───────────────────────────────');
      debugPrint('│ Status: ${err.response?.statusCode}');
      debugPrint('│ Message: ${err.message}');
      debugPrint('└────────────────────────────────────────');
    }
    handler.next(err);
  }
}
