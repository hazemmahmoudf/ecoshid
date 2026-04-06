import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/secure_storage_service.dart';
import '../../data/repos/reset_code_repo.dart';
import '../../data/model/reset_code_request_body.dart';
import 'reset_code_state.dart';

class ResetCodeCubit extends Cubit<ResetCodeState> {
  final ResetCodeRepo _resetCodeRepo;

  ResetCodeCubit(this._resetCodeRepo) : super(const ResetCodeState.initial());
Future<void> verifyCode(String code) async {
  if (code.isEmpty) {
    emit(const ResetCodeState.error("Please enter the code"));
    return;
  }

  emit(const ResetCodeState.loading());

  final result = await _resetCodeRepo.verifyResetCode(
    ResetCodeRequestBody(resetCode: code),
  );

  result.when(
    success: (response) {
     SecureStorageService.instance.clearTokens();
      emit(ResetCodeState.success(response));
    },
    failure: (error) {
      emit(
        ResetCodeState.error(
          error.apiErrorModel.message ??
              "Invalid code, please try again",
        ),
      );
    },
  );
}

  void resetState() {
    emit(const ResetCodeState.initial());
  }
}