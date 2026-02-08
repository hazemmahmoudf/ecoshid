import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/utils/navigator_extentions.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(const OtpState());
  void checkOtp(String otp) {
    final bool isEmpty = otp.isEmpty;
    final bool isComplete = otp.length == 4;
    emit(state.copyWith(isEmpty: isEmpty, isNotComplete: !isComplete));
  }
  void validateForSubmit(BuildContext context) {
    String message = "";
    if (state.isEmpty) {
      message = "Please enter the OTP";
    } else if (state.isNotComplete) {
      message = "Please complete the code";
    }
    emit(state.copyWith(message: message));
    if(state.isNotComplete==false&&state.isEmpty==false){
      context.pushNamedAndRemoveUntil(AppRoutes.newPassword, (route) => false);
    }
  }
}


