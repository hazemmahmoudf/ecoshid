import 'package:flutter_bloc/flutter_bloc.dart';
part 'new_password__form_state.dart';

class NewPasswordFormCubit extends Cubit<NewPasswordFormState> {
  NewPasswordFormCubit() : super(NewPasswordFormInitial());

  String _password = '';
  String _confirmPassword = '';

  void checkPassword(String password) {
    _password = password;

    final bool lengthOk = password.length >= 8;
    final bool hasNumber = RegExp(r'\d').hasMatch(password);
    final bool hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    final bool passwordsMatch =
        _password == _confirmPassword && _confirmPassword.isNotEmpty;

    emit(
      NewPasswordFormInitial(
        isLengthOk: lengthOk,
        hasNumber: hasNumber,
        hasUppercase: hasUppercase,
        passwordsMatch: passwordsMatch,
        showError: (state as NewPasswordFormInitial).showError,
      ),
    );
  }

  void checkConfirmPassword(String confirm) {
    _confirmPassword = confirm;

    final bool passwordsMatch =
        _password.trim() == confirm.trim() && confirm.isNotEmpty;

    emit(
      (state as NewPasswordFormInitial).copyWith(
        isLengthOk: _password.length >= 8,
        hasNumber: RegExp(r'\d').hasMatch(_password),
        hasUppercase: RegExp(r'[A-Z]').hasMatch(_password),
        passwordsMatch: passwordsMatch,
        showError: (state as NewPasswordFormInitial).showError,
      ),
    );
  }

  void validateForSubmit() {
    final current = state as NewPasswordFormInitial;
    final bool allOk =
        current.isLengthOk &&
        current.hasNumber &&
        current.hasUppercase &&
        current.passwordsMatch;

    if (!allOk) {
      emit(current.copyWith(showError: true));
    }
  }
  
}
