import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  void showBottomLogin(bool show) {
    emit((state as LoginInitial).copyWith(showBottomRegister: show));
  }
}
