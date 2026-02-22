import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'login_form_state.dart';

class LoginFormCubit extends Cubit<LoginFormState> {
  LoginFormCubit() : super(LoginFormInitial());
  void showBottomLogin(bool show) {
    emit((state as LoginFormInitial).copyWith(showBottomRegister: show));
  }
}
