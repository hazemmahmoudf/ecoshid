import 'package:json_annotation/json_annotation.dart';

part 'projection.g.dart';

@JsonSerializable()
class Projection {
  final double dailyAverage;
  final double projectedTotal;
  final bool willExceedLimit;
  final double projectedOverage;

  Projection({
    required this.dailyAverage,
    required this.projectedTotal,
    required this.willExceedLimit,
    required this.projectedOverage,
  });

  factory Projection.fromJson(Map<String, dynamic> json) =>
      _$ProjectionFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectionToJson(this);
}