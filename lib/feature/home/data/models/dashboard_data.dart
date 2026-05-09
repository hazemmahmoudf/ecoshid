import 'package:freezed_annotation/freezed_annotation.dart';
import 'device.dart';
import 'summary.dart';
import 'consumption.dart';

part 'dashboard_data.freezed.dart';
part 'dashboard_data.g.dart';

@freezed
abstract class DashboardData with _$DashboardData {
  const factory DashboardData({
    required Summary summary,
    required Consumption consumption,

    @Default([])
    List<Device> devices,

    @Default('')
    String timestamp,
  }) = _DashboardData;

  factory DashboardData.fromJson(Map<String, dynamic> json) =>
      _$DashboardDataFromJson(json);
}