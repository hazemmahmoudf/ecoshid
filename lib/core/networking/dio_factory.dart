// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../feature/auth/logic/login_cubit/auth_cubit.dart';
import '../di/dependency_injection.dart';
import '../routing/app_router.dart';
import 'network_state.dart';
import 'secure_storage_service.dart';
import 'api_constants.dart';

class DioFactory {
  DioFactory._();

  static Dio? dio;
  static DateTime? _lastErrorShownTime;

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
          int retryCount = error.requestOptions.extra['retryCount'] ?? 0;
          const maxRetries = 2;

          if (retryCount < maxRetries && _shouldRetry(error)) {
            retryCount++;
            error.requestOptions.extra['retryCount'] = retryCount;

            int delaySeconds = retryCount == 1 ? 1 : 2;
            print("🔄 Retrying (${error.requestOptions.path}) - Attempt $retryCount");

            await Future.delayed(Duration(seconds: delaySeconds));

            try {
              final response = await dio!.fetch(error.requestOptions);
              return handler.resolve(response);
            } on DioException catch (e) {
              error = e;
            }
          }

          bool canShowError = _lastErrorShownTime == null ||
              DateTime.now().difference(_lastErrorShownTime!) > const Duration(seconds: 3);

          bool isNetworkError = error.type == DioExceptionType.connectionError ||
              error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.sendTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.error is SocketException;

          if (isNetworkError) {
            NetworkState.isConnectionError.value = true;
            if (canShowError) {
              _lastErrorShownTime = DateTime.now();
            }
          }
          else if (error.response?.statusCode == 401) {
            _handleForceLogout();
          }
          else if (error.response?.statusCode == 404 ) {
          }
          // else if ((error.response?.statusCode ?? 0) >= 500) {
          //   NetworkState.serverErrorMessage.value = "Something went wrong.";
          //   if (canShowError) {
          //     _lastErrorShownTime = DateTime.now();
          //   }
          // }
          else {
            if (canShowError) {
              _lastErrorShownTime = DateTime.now();
            }
          }

          return handler.next(error);
        },      ),
    );
  }

  static bool _shouldRetry(DioException error) {
    return error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.connectionError ||
        (error.type == DioExceptionType.receiveTimeout &&
            error.requestOptions.method == 'GET');
  }

  static void _handleForceLogout() async {
    await SecureStorageService.instance.clearTokens();
    getIt<AuthCubit>().resetState();
    AppRouter.router.go(AppRouter.kLogin);
    print("⛔ Session Expired - User Logged Out");
  }
}
