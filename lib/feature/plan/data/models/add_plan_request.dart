import 'package:json_annotation/json_annotation.dart';

part 'add_plan_request.g.dart';

@JsonSerializable(includeIfNull: false)
class AddPlanRequest {
  @JsonKey(name: 'max_cost')
  final String? maxCost;

  @JsonKey(name: 'max_kwh')
  final String? maxKwh;

  final String date;

  AddPlanRequest({
    this.maxCost,
    this.maxKwh,
    required this.date,
  });

  factory AddPlanRequest.withCost({
    required String maxCost,
    required String date,
  }) {
    return AddPlanRequest(
      maxCost: maxCost,
      date: date,
    );
  }

  factory AddPlanRequest.withKwh({
    required String maxKwh,
    required String date,
  }) {
    return AddPlanRequest(
      maxKwh: maxKwh,
      date: date,
    );
  }

  factory AddPlanRequest.fromJson(Map<String, dynamic> json) =>
      _$AddPlanRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddPlanRequestToJson(this);
}