import 'package:json_annotation/json_annotation.dart';

import 'plan_limit.dart';
import 'plan_progress.dart';
import 'usage.dart';

part 'consumption.g.dart';

@JsonSerializable(explicitToJson: true)
class Consumption {
  final Usage today;
  final Usage month;
  final PlanLimit planLimit;
  final PlanProgress planProgress;

  Consumption({
    required this.today,
    required this.month,
    required this.planLimit,
    required this.planProgress,
  });

  factory Consumption.fromJson(Map<String, dynamic> json) =>
      _$ConsumptionFromJson(json);

  Map<String, dynamic> toJson() => _$ConsumptionToJson(this);
}