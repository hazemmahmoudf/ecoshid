part of 'login_form_cubit.dart';

@immutable
sealed class LoginFormState {}

final class LoginFormInitial extends LoginFormState {
  final bool showBottomRegister;
  LoginFormInitial({this.showBottomRegister = false});

  LoginFormInitial copyWith({bool? showBottomRegister}) {
    return LoginFormInitial(
      showBottomRegister: showBottomRegister ?? this.showBottomRegister,
    );
  }
}
