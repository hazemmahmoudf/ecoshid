

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'reports_state.dart';

class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit() : super(ReportsInitial(selectedIndex: 0));

  void changeIndex(int index) {
    emit(UpdateDate(selectedIndex: index));
  }
}
