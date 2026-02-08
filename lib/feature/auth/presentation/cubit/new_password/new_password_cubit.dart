import 'package:flutter_bloc/flutter_bloc.dart';

import 'new_password_state.dart';

class NewPasswordCubit extends Cubit<NewPasswordState> {
  NewPasswordCubit(): super(const NewPasswordState());
  String _password = '';

  void checkPassword(String password) {
    _password = password;
    final bool lengthOk = password.length >= 8;
    final bool hasNumber = RegExp(r'\d').hasMatch(password);
    final bool hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    final bool passwordsMatch =state.passwordsMatch;
    emit(state.copyWith(isLengthOk: lengthOk, hasNumber: hasNumber, hasUppercase: hasUppercase, passwordsMatch: passwordsMatch));
  }
  void checkConfirmPassword(String confirm) {
    final bool passwordsMatch = _password.trim() == confirm.trim() && confirm.isNotEmpty;
    emit(state.copyWith(passwordsMatch: passwordsMatch));

  }
  void validateForSubmit() {
    final bool allOk = state.isLengthOk && state.hasNumber && state.hasUppercase && state.passwordsMatch;
    if (!allOk) {
      emit(state.copyWith(showError: true));
    }
  }

}



