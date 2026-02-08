import 'package:equatable/equatable.dart';

class NewPasswordState extends Equatable{
  final bool isLengthOk;
  final bool hasNumber;
  final bool hasUppercase;
  final bool passwordsMatch;
  final bool showError;
 const NewPasswordState({  this.isLengthOk=false,  this.hasNumber=false,  this.hasUppercase=false,  this.passwordsMatch=false,  this.showError=false});
  NewPasswordState copyWith({bool? isLengthOk, bool? hasNumber, bool? hasUppercase, bool? passwordsMatch, bool? showError}){
    return NewPasswordState(
      isLengthOk: isLengthOk ?? this.isLengthOk,
      hasNumber: hasNumber ?? this.hasNumber,
      hasUppercase: hasUppercase ?? this.hasUppercase,
      passwordsMatch: passwordsMatch?? this.passwordsMatch,
      showError: showError?? this.showError,
    );
  }

  @override
  List<Object?> get props => [isLengthOk, hasNumber, hasUppercase, passwordsMatch, showError];

}
