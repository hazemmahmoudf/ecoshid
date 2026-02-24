import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/model/reset_password_request_body.dart';
import '../../data/repos/reset_password_repo.dart';
import 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {

  final formKey = GlobalKey<FormState>();

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final ResetPasswordRepo _resetPasswordRepo;

  ResetPasswordCubit(this._resetPasswordRepo)
      : super(const ResetPasswordState.initial());

  Future<void> resetPassword({
    required String email,
  }) async {
    emit(const ResetPasswordState.loading());

    final result = await _resetPasswordRepo.resetPassword(
      ResetPasswordRequestBody(
        email: email,
        password: passwordController.text.trim(),
      ),
    );

    result.when(
      success: (response) {
        emit(ResetPasswordState.success(response));
      },
      failure: (error) {
        emit(
          ResetPasswordState.error(
            error.apiErrorModel.message ?? "Something went wrong, please try again later",
          ),
        );
      },
    );
  }

void emitEmailError() {
  emit(const ResetPasswordState.error(
    "Invalid or missing email. Please restart the reset process.",
  ));
}


  void resetState() {
    emit(const ResetPasswordState.initial());
  }
  @override
  Future<void> close() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
