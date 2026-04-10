import 'package:json_annotation/json_annotation.dart';
part 'plan_limit.g.dart';

@JsonSerializable()
class PlanLimit {
  final double maxKwh;
  final double maxCost;
  final double currentUsage;
  final double remainingKwh;
  final double remainingCost;

  PlanLimit({
    required this.maxKwh,
    required this.maxCost,
    required this.currentUsage,
    required this.remainingKwh,
    required this.remainingCost,
  });

  factory PlanLimit.fromJson(Map<String, dynamic> json) =>
      _$PlanLimitFromJson(json);

  Map<String, dynamic> toJson() => _$PlanLimitToJson(this);
}