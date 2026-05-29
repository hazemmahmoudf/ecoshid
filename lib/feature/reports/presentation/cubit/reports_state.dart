import 'package:equatable/equatable.dart';

class ReportsState extends Equatable {
  final int selectedIndex;
  final DateTime selectedDate;
  final DateTime? previousDate;

  const ReportsState({
    this.selectedIndex = 0,
    required this.selectedDate,
    this.previousDate,
  });

  ReportsState copyWith({
    int? selectedIndex,
    DateTime? selectedDate,
    DateTime? previousDate,
  }) {
    return ReportsState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      selectedDate: selectedDate ?? this.selectedDate,
      previousDate: previousDate ?? this.previousDate,
    );
  }

  @override
  List<Object?> get props => [selectedIndex, selectedDate, previousDate];
}
