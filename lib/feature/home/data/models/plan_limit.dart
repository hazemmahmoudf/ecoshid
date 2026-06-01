import 'package:json_annotation/json_annotation.dart';

part 'plan_limit.g.dart';

@JsonSerializable()
class PlanLimit {
  @JsonKey(defaultValue: 0)
  final num maxKwh;
  @JsonKey(defaultValue: 0)
  final num maxCost;
  @JsonKey(defaultValue: 0)
  final num currentUsage;
  @JsonKey(defaultValue: 0)
  final num currentCost;
  @JsonKey(defaultValue: 0)
  final num remainingKwh;
  @JsonKey(defaultValue: 0)
  final num remainingCost;

  PlanLimit({
    required this.maxKwh,
    required this.maxCost,
    required this.currentUsage,
    required this.currentCost,
    required this.remainingKwh,
    required this.remainingCost,
  });

  factory PlanLimit.fromJson(Map<String, dynamic> json) =>
      _$PlanLimitFromJson(json);

  Map<String, dynamic> toJson() => _$PlanLimitToJson(this);
}
