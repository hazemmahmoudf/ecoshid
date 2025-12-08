part of 'new_password_cubit.dart';

@immutable
sealed class NewPasswordState {}

final class NewPasswordInitial extends NewPasswordState {
 bool isFirstCondition;
 bool isSecondCondition;
 bool isThirdCondition;

 NewPasswordInitial({required this.isFirstCondition, required this.isSecondCondition,
   required this.isThirdCondition});

 NewPasswordInitial copyWith({bool? isFirst,bool? isSecond,bool? isThird}){
   return NewPasswordInitial(isFirstCondition: isFirst??isFirstCondition,isSecondCondition: isSecond??isSecondCondition,isThirdCondition: isThird??isThirdCondition);
 }

}
