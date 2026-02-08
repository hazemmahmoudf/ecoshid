import 'package:ecoshid/feature/reports/presentation/cubit/reports_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit() : super( ReportsState(selectedDate: DateTime.now()));
  void changeIndex(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
  void changeDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }
  String monthName(int month) {
    const months = [
      "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December"
    ];
    return months[month - 1];
  }

}


// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// part 'reports_state.dart';
//
// class ReportsCubit extends Cubit<ReportsState> {
//   ReportsCubit() : super(ReportsInitial(selectedIndex: 0));
//
//   void changeIndex(int index) {
//     emit(UpdateDate(selectedIndex: index));
//   }
// }
