part of 'register_form_cubit.dart';

sealed class RegisterFormState {}

final class RegisterFormInitial extends RegisterFormState {
  final Gender selectedGender;
  final bool showBottomLogin;
  RegisterFormInitial({
    required this.selectedGender,
    this.showBottomLogin = false,
  });
  RegisterFormInitial copyWith({
    Gender? selectedGender,
    bool? showBottomLogin,
  }) {
    return RegisterFormInitial(
      selectedGender: selectedGender ?? this.selectedGender,
      showBottomLogin: showBottomLogin ?? this.showBottomLogin,
    );
  }
}
