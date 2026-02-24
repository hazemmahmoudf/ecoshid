// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../feature/auth/logic/login_cubit/auth_cubit.dart';
import '../di/dependency_injection.dart';
import 'secure_storage_service.dart';
import 'api_constants.dart';

class DioFactory {
  DioFactory._();

  static Dio? dio;

  static Dio getDio() {
    Duration timeout = const Duration(seconds: 30);

    if (dio == null) {
      dio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.apiBaseUrl,
          connectTimeout: timeout,
          receiveTimeout: timeout,
          headers: {'Content-Type': 'application/json'},
        ),
      );
      addDioInterceptors();
    }
    return dio!;
  }

  static void addDioInterceptors() {
    if (!kReleaseMode) {
      dio!.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
        ),
      );
    }

    dio!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final authEndpoints = [
            ApiConstants.login,
            ApiConstants.signup,
            ApiConstants.forgetPassword,
            ApiConstants.resetCode,
            ApiConstants.resetPassword,
          ];

          if (!authEndpoints.contains(options.path)) {
            final token = await SecureStorageService.instance.readAccessToken();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            _handleForceLogout();
          }
          return handler.next(error);
        },
      ),
    );
  }

  static void _handleForceLogout() async {
    await SecureStorageService.instance.clearTokens();
    getIt<AuthCubit>().resetState();
    print("⛔ Session Expired - User Logged Out");
  }
}
