// create onboarding state
import 'package:equatable/equatable.dart';

class OnboardState extends Equatable{
  // constructor

  const OnboardState({ this.index=0, this.title="Next", this.skip="Skip"});

  // attributes
  final int index;
  final String title;
  final String skip;

  // copyWith
  OnboardState copyWith({int? index,
    String? title,
    String? skip}){
    return OnboardState(index: index??this.index, title: title??this.title, skip: skip??this.skip);
  }

  @override
  List<Object?> get props => [index, title, skip];




}


