import 'package:flutter_bloc/flutter_bloc.dart';

import 'onboard_state.dart';

class OnboardCubit extends Cubit<OnboardState>{
  OnboardCubit():super(const OnboardState());
  void _changeIndex(int index){
    if(index<2){
      emit(state.copyWith(index: index,title: "Next",skip: "Skip"));
    }else if(index==2){
      emit(state.copyWith(title: "Start Now",skip: "",index: index));
    }
  }
  void updateBySwipe(int newIndex){
    _changeIndex(newIndex);
  }
  void updatePage(){
    _changeIndex(state.index+1);
  }

}


