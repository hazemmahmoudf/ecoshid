import 'package:json_annotation/json_annotation.dart';
import 'summary.dart';
import 'consumption.dart';
import 'device.dart';

part 'dashboard_data.g.dart';

@JsonSerializable(explicitToJson: true)
class DashboardData {
  final Summary summary;
  final Consumption consumption;
  final List<Device> devices;
  final String timestamp;

  DashboardData({
    required this.summary,
    required this.consumption,
    required this.devices,
    required this.timestamp,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) =>
      _$DashboardDataFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardDataToJson(this);
}