part of 'onboard_cubit.dart';

@immutable
 class OnboardState {
  final int index;
  final String title;
  final String skip;

  const OnboardState({required this.index, required this.title, required this.skip});

  OnboardState copyWith({int? index,
    String? title,
    String? skip}){
    return OnboardState(index: index??this.index, title: title??this.title, skip: skip??this.skip);
  }


}

final class OnboardInitial extends OnboardState {
  const OnboardInitial():super(index: 0,title: "Next",skip: "Skip");

}


