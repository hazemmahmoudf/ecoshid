import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/forget_password_repo.dart';
import '../../data/model/forget_password_request_body.dart';
import 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final ForgetPasswordRepo _forgetPasswordRepo;

  ForgetPasswordCubit(this._forgetPasswordRepo)
    : super(const ForgetPasswordState.initial());

  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

Future<void> forgetPassword({required String email}) async {
  emit(const ForgetPasswordState.loading());

  final result = await _forgetPasswordRepo.forgetPassword(
    ForgetPasswordRequestBody(email: email),
  );

  result.when(
    success: (response) {
      emit(ForgetPasswordState.success(response.message));
    },
    failure: (error) {
      emit(
        ForgetPasswordState.error(
          error.apiErrorModel.message ??
              'Something went wrong, please try again later',
        ),
      );
    },
  );
}

  void resetState() {
    emit(const ForgetPasswordState.initial());
  }

}
