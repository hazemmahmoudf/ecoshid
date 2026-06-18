// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/helper/fcm_token_helper.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/secure_storage_service.dart';
import '../../data/model/login_request_body.dart';
import '../../data/repos/auth_repo.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  AuthCubit(this._authRepo) : super(const AuthState.initial());

  // -------- LOGIN --------
  Future<void> login(LoginRequestBody body) async {
    if (isClosed) return;

    emit(const AuthState.loading());

    final result = await _authRepo.login(body);

    if (isClosed) return;

    result.when(
      success: (authResponse) async {
        if (authResponse.token != null) {
          await SecureStorageService.instance.saveAccessToken(
            authResponse.token!,
          );
        }
        final role = authResponse.data?.role;

        if (role != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('role', role);
        }
        
        // Register FCM token (works whether permission granted or denied)
        await FcmTokenHelper.registerFcmToken();

        // Sync notification state with backend based on OS permission
        await FcmTokenHelper.syncNotificationStateWithBackend();

        if (!isClosed) {
          emit(AuthState.success(role));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            AuthState.error(
              error.apiErrorModel.message ??
                  "Unable to log in. Please try again.",
            ),
          );
        }
      },
    );
  }

  // -------- LOGOUT --------
  Future<ApiResult> logout() async {
    if (!isClosed) emit(const AuthState.loading());

    final result = await _authRepo.logout();

    result.when(
      success: (_) async {
        await SecureStorageService.instance.clearTokens();
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
        if (!isClosed) emit(const AuthState.success(null));
      },
      failure: (error) {
        if (!isClosed) {
          emit(AuthState.error(error.apiErrorModel.message ?? "Logout failed"));
        }
      },
    );

    return result;
  }

  // -------- DELETE ACCOUNT --------
  Future<ApiResult> deleteUser() async {
    if (!isClosed) emit(const AuthState.loading());

    final result = await _authRepo.deleteUser();

    result.when(
      success: (_) async {
        await SecureStorageService.instance.clearTokens();
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
        if (!isClosed) emit(const AuthState.success(null));
      },
      failure: (error) {
        if (!isClosed) {
          emit(AuthState.error(error.apiErrorModel.message ?? "Delete failed"));
        }
      },
    );

    return result;
  }

  void resetState() {
    emit(const AuthState.initial());
  }

  Future<void> forceLogout(BuildContext context) async {
    await SecureStorageService.instance.clearTokens();
  }
}
