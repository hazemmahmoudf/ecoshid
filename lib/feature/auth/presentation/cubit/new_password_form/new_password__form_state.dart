part of 'new_password_form_cubit.dart';

sealed class NewPasswordFormState {}

final class NewPasswordFormInitial extends NewPasswordFormState {
  final bool isLengthOk;
  final bool hasNumber;
  final bool hasUppercase;
  final bool passwordsMatch;
  final bool showError;

  NewPasswordFormInitial({
    this.isLengthOk = false,
    this.hasNumber = false,
    this.hasUppercase = false,
    this.passwordsMatch = false,
    this.showError = false,
  });

  NewPasswordFormInitial copyWith({
    bool? isLengthOk,
    bool? hasNumber,
    bool? hasUppercase,
    bool? passwordsMatch,
    bool? showError,
  }) {
    return NewPasswordFormInitial(
      isLengthOk: isLengthOk ?? this.isLengthOk,
      hasNumber: hasNumber ?? this.hasNumber,
      hasUppercase: hasUppercase ?? this.hasUppercase,
      passwordsMatch: passwordsMatch ?? this.passwordsMatch,
      showError: showError ?? this.showError,
    );
  }
}
