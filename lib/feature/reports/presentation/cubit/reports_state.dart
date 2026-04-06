import 'package:equatable/equatable.dart';
class ReportsState extends Equatable {
  final int selectedIndex;
 final DateTime selectedDate;


    const ReportsState({this.selectedIndex = 0,required   this.selectedDate});
  ReportsState copyWith({int? selectedIndex,DateTime? selectedDate}) {
    return ReportsState(
      selectedIndex: selectedIndex ?? this.selectedIndex, selectedDate: selectedDate ?? this.selectedDate,
    );
  }

  @override
  List<Object?> get props => [selectedIndex,selectedDate];


}


// part of 'reports_cubit.dart';
//
// @immutable
// sealed class ReportsState {}
//
// final class ReportsInitial extends ReportsState {
//   final int selectedIndex;
//   ReportsInitial({this.selectedIndex = 0});
// }
//
// final class UpdateDate extends ReportsState {
//   final int selectedIndex;
//
//   UpdateDate({required this.selectedIndex});
//
//   UpdateDate copyWith({int? selectedIndex}) {
//     return UpdateDate(
//       selectedIndex: selectedIndex ?? this.selectedIndex,
//     );
//   }
// }
