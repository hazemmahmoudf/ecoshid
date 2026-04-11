import 'package:json_annotation/json_annotation.dart';
import 'plan_data.dart';

part 'plan_response.g.dart';

@JsonSerializable(explicitToJson: true)
class PlanResponse {
  final String status;
  final String message;
  final PlanData data;

  PlanResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PlanResponse.fromJson(Map<String, dynamic> json) =>
      _$PlanResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlanResponseToJson(this);
}