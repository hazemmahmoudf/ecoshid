import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'otp_form_state.dart';

class OtpFormCubit extends Cubit<OtpFormState> {
  String otpCode = "";

  OtpFormCubit() : super(OtpFormInitial());

  void updateOtp(String value) {
    otpCode = value;
    emit(
      OtpFormVerificationState(
        isEmpty: value.isEmpty,
        isComplete: value.length == 4,
        message: "",
      ),
    );
  }

  void validateForSubmit() {
    if (otpCode.isEmpty) {
      emit(
        OtpFormVerificationState(
          isEmpty: true,
          isComplete: false,
          message: "Please enter the OTP",
        ),
      );
      return;
    }

    if (otpCode.length < 4) {
      emit(
        OtpFormVerificationState(
          isEmpty: false,
          isComplete: false,
          message: "Please complete the code",
        ),
      );
      return;
    }

    emit(OtpFormSuccess());
  }
}
