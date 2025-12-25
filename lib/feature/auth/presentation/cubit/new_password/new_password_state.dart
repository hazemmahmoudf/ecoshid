part of 'new_password_cubit.dart';

sealed class NewPasswordState {}

final class NewPasswordInitial extends NewPasswordState {
  final bool isLengthOk;
  final bool hasNumber;
  final bool hasUppercase;
  final bool passwordsMatch;
  final bool showError;

  NewPasswordInitial({
    this.isLengthOk = false,
    this.hasNumber = false,
    this.hasUppercase = false,
    this.passwordsMatch = false,
    this.showError = false,
  });

  NewPasswordInitial copyWith({
    bool? isLengthOk,
    bool? hasNumber,
    bool? hasUppercase,
    bool? passwordsMatch,
    bool? showError,
  }) {
    return NewPasswordInitial(
      isLengthOk: isLengthOk ?? this.isLengthOk,
      hasNumber: hasNumber ?? this.hasNumber,
      hasUppercase: hasUppercase ?? this.hasUppercase,
      passwordsMatch: passwordsMatch ?? this.passwordsMatch,
      showError: showError ?? this.showError,
    );
  }
}