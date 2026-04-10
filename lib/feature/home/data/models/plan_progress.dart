import 'package:json_annotation/json_annotation.dart';

part 'plan_progress.g.dart';

@JsonSerializable()
class PlanProgress {
  final double percentage;
  final String status;

  PlanProgress({
    required this.percentage,
    required this.status,
  });

  factory PlanProgress.fromJson(Map<String, dynamic> json) =>
      _$PlanProgressFromJson(json);

  Map<String, dynamic> toJson() => _$PlanProgressToJson(this);
}