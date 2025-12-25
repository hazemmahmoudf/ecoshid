import 'package:bloc/bloc.dart';
import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(OtpInitial());
  void updateOtp(String value) {
    emit(OtpVerificationState(
      isEmpty: value.isEmpty,
      isComplete: value.length == 4,
      message: "",
    ));
  }

  void validateForSubmit(BuildContext c) {
    if (state is OtpInitial) {
      emit( OtpVerificationState(
        isEmpty: true,
        isComplete: false,
        message: "Please enter the OTP",
      ));
      return;
    }

    final current = state as OtpVerificationState;

    if (current.isEmpty) {
      emit(current.copyWith(message: "Please enter the OTP"));
    } else if (!current.isComplete) {
      emit(current.copyWith(message: "Please complete the code"));
    } else {
      c.pushNamed(AppRoutes.newPassword);
      emit(current.copyWith(message: null));
    }
  }
}
