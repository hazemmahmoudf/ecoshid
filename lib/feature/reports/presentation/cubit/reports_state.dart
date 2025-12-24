part of 'reports_cubit.dart';

@immutable
sealed class ReportsState {}

final class ReportsInitial extends ReportsState {
  final int selectedIndex;
  ReportsInitial({this.selectedIndex = 0});
}

final class UpdateDate extends ReportsState {
  final int selectedIndex;

  UpdateDate({required this.selectedIndex});

  UpdateDate copyWith({int? selectedIndex}) {
    return UpdateDate(
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}
