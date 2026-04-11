import 'package:json_annotation/json_annotation.dart';
import 'plan_data.dart';
import 'projection.dart';
import 'alerts.dart';

part 'plan_response.g.dart';

@JsonSerializable(explicitToJson: true)
class PlanResponse {
  final String status;
  final String message;
  final PlanData data;
  final Projection projection;
  final Alerts alerts;
  final String recommendation;

  PlanResponse({
    required this.status,
    required this.message,
    required this.data,
    required this.projection,
    required this.alerts,
    required this.recommendation,
  });

  factory PlanResponse.fromJson(Map<String, dynamic> json) =>
      _$PlanResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlanResponseToJson(this);
}