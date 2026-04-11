import 'package:json_annotation/json_annotation.dart';
import 'plan_data.dart';
import 'projection.dart';
import 'alerts.dart';

part 'current_plan_response.g.dart';

@JsonSerializable(explicitToJson: true)
class CurrentPlanResponse {
  final String status;
  final String message;
  final PlanData data;
  final Projection projection;
  final Alerts alerts;
  final String recommendation;

  CurrentPlanResponse({
    required this.status,
    required this.message,
    required this.data,
    required this.projection,
    required this.alerts,
    required this.recommendation,
  });

  factory CurrentPlanResponse.fromJson(Map<String, dynamic> json) =>
      _$CurrentPlanResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CurrentPlanResponseToJson(this);
}