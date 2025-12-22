part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {
  final bool showBottomRegister;
  LoginInitial({ this.showBottomRegister=false});

  LoginInitial copyWith({bool? showBottomRegister}){
    return LoginInitial(showBottomRegister: showBottomRegister??this.showBottomRegister);
  }

}
