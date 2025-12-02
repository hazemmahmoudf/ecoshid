import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'onboard_state.dart';

class OnboardCubit extends Cubit<OnboardState> {
  OnboardCubit() : super(OnboardInitial());


void _emitUpdateState(int newIndex){
  if(newIndex ==2){
    emit(state.copyWith(title: "Start Now",skip: "",index: newIndex));
  }
  else{
    emit(state.copyWith(title: "Next",skip: "Skip",index: newIndex));
  }
}
void changeIndex(){
 if(state.index<2){
   final newIndex=state.index+1;
   _emitUpdateState(newIndex);
 }}
 void updateBySwipe(int newIndex){
   _emitUpdateState(newIndex);
 }
}


