import 'package:flutter_bloc/flutter_bloc.dart';
import '../../ui/widgets/gender_selector.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial(selectedGender: Gender.male));

  void changeGender(Gender gender){
    if(state is RegisterInitial){
      emit((state as RegisterInitial).copyWith(selectedGender: gender));
    }
  }
  void showBottomLogin(bool show) {
    final currentState = state as RegisterInitial;

    if (currentState.showBottomLogin == show) return;

    emit(currentState.copyWith(showBottomLogin: show));
  }

}
