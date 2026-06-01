import 'package:json_annotation/json_annotation.dart';

part 'plan_data.g.dart';

@JsonSerializable()
class PlanData {
  @JsonKey(name: '_id')
  final String id;

  final String month;

  @JsonKey(name: 'max_kwh')
  final double maxKwh;

  @JsonKey(name: 'max_cost')
  final double maxCost;

  @JsonKey(name: 'current_usage')
  final double currentUsage;
  @JsonKey(name: 'current_cost')
  final double currentCost;

  final double progress;
  final String status;
  final bool isCompleted;

  final String createdAt;
  final String updatedAt;

  @JsonKey(name: '__v')
  final int v;

  final String userId;

  PlanData({
    required this.id,
    required this.month,
    required this.maxKwh,
    required this.maxCost,
    required this.currentUsage,
    required this.progress,
    required this.status,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.userId,
    required this.currentCost,
  });

  factory PlanData.fromJson(Map<String, dynamic> json) => _$PlanDataFromJson(json);

  Map<String, dynamic> toJson() => _$PlanDataToJson(this);
}
