import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpTimerCubit extends Cubit<int> {
  Timer? _timer;

  OtpTimerCubit() : super(0); // يبدأ بـ 0

  void startTimer({int seconds = 600}) {
    // 10 دقائق = 600 ثانية
    _timer?.cancel();
    emit(seconds);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state <= 0) {
        timer.cancel();
      } else {
        emit(state - 1);
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
