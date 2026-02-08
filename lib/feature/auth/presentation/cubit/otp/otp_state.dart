import 'package:equatable/equatable.dart';

class OtpState extends Equatable{
  final bool isEmpty;
  final bool isNotComplete;
  final String message;

const OtpState({this.isEmpty=true, this.isNotComplete=true, this.message=""});
OtpState copyWith({bool? isEmpty, bool? isNotComplete, String? message}){
  return OtpState(
    isEmpty: isEmpty??this.isEmpty,
    isNotComplete: isNotComplete??this.isNotComplete,
    message: message??this.message,
  );
}
  @override
  List<Object?> get props =>[isEmpty, isNotComplete, message];
}


