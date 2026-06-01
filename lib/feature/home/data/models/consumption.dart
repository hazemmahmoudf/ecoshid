import 'package:json_annotation/json_annotation.dart';

import 'plan_limit.dart';
import 'plan_progress.dart';
import 'usage.dart';

part 'consumption.g.dart';

@JsonSerializable(explicitToJson: true)
class Consumption {
  @JsonKey(fromJson: _usageFromJson)
  final Usage today;
  
  @JsonKey(fromJson: _usageFromJson)
  final Usage month;
  
  @JsonKey(fromJson: _planLimitFromJson)
  final PlanLimit planLimit;
  
  @JsonKey(fromJson: _planProgressFromJson)
  final PlanProgress planProgress;

  Consumption({
    required this.today,
    required this.month,
    required this.planLimit,
    required this.planProgress,
  });

  static Usage _usageFromJson(dynamic json) =>
      json == null ? Usage(total: 0, cost: 0) : Usage.fromJson(json as Map<String, dynamic>);

  static PlanLimit _planLimitFromJson(dynamic json) =>
      json == null ? PlanLimit(maxKwh: 0, maxCost: 0, currentUsage: 0, remainingKwh: 0, remainingCost: 0, currentCost: 0) 
      : PlanLimit.fromJson(json as Map<String, dynamic>);

  static PlanProgress _planProgressFromJson(dynamic json) =>
      json == null ? PlanProgress(percentage: 0, status: 'No Plan') 
      : PlanProgress.fromJson(json as Map<String, dynamic>);

  factory Consumption.fromJson(Map<String, dynamic> json) =>
      _$ConsumptionFromJson(json);

  Map<String, dynamic> toJson() => _$ConsumptionToJson(this);
}
