part of 'otp_cubit.dart';

@immutable
sealed class OtpState {}

final class OtpInitial extends OtpState {
  final bool isEmpty = true;
  final bool isComplete = false;
  final String message ="";

   OtpInitial();
}
final class OtpVerificationState extends OtpState {
  final bool isEmpty;
  final bool isComplete;
  final String message;

   OtpVerificationState({
    required this.isEmpty,
    required this.isComplete,
    required this.message,
  });

  OtpVerificationState copyWith({
    bool? isEmpty,
    bool? isComplete,
    String? message,
  }) {
    return OtpVerificationState(
      isEmpty: isEmpty ?? this.isEmpty,
      isComplete: isComplete ?? this.isComplete,
      message: message ?? this.message,
    );
  }
}
