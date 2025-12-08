import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'new_password_state.dart';

class NewPasswordCubit extends Cubit<NewPasswordState> {
  NewPasswordCubit() : super(NewPasswordInitial(isFirstCondition: false, isSecondCondition: false, isThirdCondition: false));

  void checkPassword(String value){
    if (value.length > 8) {
emit((state as  NewPasswordInitial).copyWith(isFirst: true));
    }
    if(value.length<8){
      emit((state as  NewPasswordInitial).copyWith(isFirst: false));

    }
    if (RegExp(r'.*\d.*').hasMatch(value)) {
      emit((state as  NewPasswordInitial).copyWith(isSecond: true));
    }if (!RegExp(r'.*\d.*').hasMatch(value)) {
      emit((state as  NewPasswordInitial).copyWith(isSecond: false));
    }

    if (RegExp(r'.*[A-Z].*').hasMatch(value)) {
      emit((state as  NewPasswordInitial).copyWith(isThird: true));
    }if (!RegExp(r'.*[A-Z].*').hasMatch(value)) {
      emit((state as  NewPasswordInitial).copyWith(isThird: false));
    }
  }
}
