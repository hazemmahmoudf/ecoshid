part of 'register_cubit.dart';

@immutable
sealed class RegisterState {}

final class RegisterInitial extends RegisterState {
  final Gender selectedGender;
  final bool showBottomLogin;
  RegisterInitial({required this.selectedGender, this.showBottomLogin = false});
  RegisterInitial copyWith({Gender? selectedGender, bool? showBottomLogin}) {
    return RegisterInitial(
      selectedGender: selectedGender ?? this.selectedGender,
      showBottomLogin: showBottomLogin ?? this.showBottomLogin,
    );
  }
}
