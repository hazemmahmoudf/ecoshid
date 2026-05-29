import 'package:ecoshid/feature/reports/presentation/cubit/reports_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit() : super(ReportsState(selectedDate: DateTime.now()));

  void changeIndex(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  void changeDate(DateTime date) {
    emit(state.copyWith(
      previousDate: state.selectedDate,
      selectedDate: date,
    ));
  }

  void revertDate() {
    if (state.previousDate != null) {
      emit(state.copyWith(
        selectedDate: state.previousDate,
        previousDate: null,
      ));
    }
  }

  String monthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return months[month - 1];
  }
}
