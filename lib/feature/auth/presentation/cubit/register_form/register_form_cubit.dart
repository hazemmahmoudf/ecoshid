import 'package:flutter_bloc/flutter_bloc.dart';

import '../../ui/widgets/gender_selector.dart';
part 'register_form_state.dart';

class RegisterFormCubit extends Cubit<RegisterFormState> {
  RegisterFormCubit() : super(RegisterFormInitial(selectedGender: Gender.male));

  void changeGender(Gender gender) {
    if (state is RegisterFormInitial) {
      emit((state as RegisterFormInitial).copyWith(selectedGender: gender));
    }
  }

  void showBottomLogin(bool show) {
    emit((state as RegisterFormInitial).copyWith(showBottomLogin: show));
  }
}
