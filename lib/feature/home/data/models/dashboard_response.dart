import 'package:json_annotation/json_annotation.dart';
import 'dashboard_data.dart';

part 'dashboard_response.g.dart';

@JsonSerializable(explicitToJson: true)
class DashboardResponse {
  final String status;
  final String message;
  final DashboardData data;

  DashboardResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) =>
      _$DashboardResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardResponseToJson(this);
}