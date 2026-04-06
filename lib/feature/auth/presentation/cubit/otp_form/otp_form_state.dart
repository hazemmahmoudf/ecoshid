part of 'otp_form_cubit.dart';

@immutable
sealed class OtpFormState {}

final class OtpFormInitial extends OtpFormState {
  final bool isEmpty = true;
  final bool isComplete = false;
  final String message = "";

  OtpFormInitial();
}

final class OtpFormVerificationState extends OtpFormState {
  final bool isEmpty;
  final bool isComplete;
  final String message;

  OtpFormVerificationState({
    required this.isEmpty,
    required this.isComplete,
    required this.message,
  });

  OtpFormVerificationState copyWith({
    bool? isEmpty,
    bool? isComplete,
    String? message,
  }) {
    return OtpFormVerificationState(
      isEmpty: isEmpty ?? this.isEmpty,
      isComplete: isComplete ?? this.isComplete,
      message: message ?? this.message,
    );
  }
}

final class OtpFormSuccess extends OtpFormState {}
