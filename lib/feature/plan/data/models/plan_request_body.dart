import 'package:json_annotation/json_annotation.dart';

part 'plan_request_body.g.dart';

@JsonSerializable(includeIfNull: false)
class PlanRequestBody {
  @JsonKey(name: 'max_cost')
  final String? maxCost;

  @JsonKey(name: 'max_kwh')
  final String? maxKwh;

  final String date;

  PlanRequestBody({
    this.maxCost,
    this.maxKwh,
    required this.date,
  });

  factory PlanRequestBody.withCost({
    required String maxCost,
    required String date,
  }) {
    return  PlanRequestBody(
      maxCost: maxCost,
      date: date,
    );
  }

  factory PlanRequestBody.withKwh({
    required String maxKwh,
    required String date,
  }) {
    return PlanRequestBody(
      maxKwh: maxKwh,
      date: date,
    );
  }

  factory PlanRequestBody.fromJson(Map<String, dynamic> json) =>
      _$PlanRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$PlanRequestBodyToJson(this);
}