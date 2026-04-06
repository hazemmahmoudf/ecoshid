import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/secure_storage_service.dart';
import '../../data/model/change_password_request.dart';
import '../../data/repos/profile_repo.dart';
import 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  final ProfileRepo _profileRepo;

  ChangePasswordCubit(this._profileRepo)
      : super(const ChangePasswordState.initial());

  final formKey = GlobalKey<FormState>();
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  Future<void> changePassword() async {
    if (!formKey.currentState!.validate()) return;

    emit(const ChangePasswordState.loading());

    final request = ChangePasswordRequest(
      currentPassword: currentPasswordController.text.trim(),
      newPassword: newPasswordController.text.trim(),
      confirmPassword: confirmPasswordController.text.trim(),
    );

    final result = await _profileRepo.changePassword(request);

    result.when(
      success: (response) async{
       await SecureStorageService.instance.clearTokens();
        emit(ChangePasswordState.success(response));
      },
      failure: (error) {
        emit(ChangePasswordState.error(
          error.apiErrorModel.message ?? "Failed to change password",
        ));
      },
    );
  }

    void resetState() {
    emit(const ChangePasswordState.initial());
  }

  @override
  Future<void> close() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
