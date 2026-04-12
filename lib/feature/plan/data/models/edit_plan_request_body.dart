import 'package:json_annotation/json_annotation.dart';

part 'edit_plan_request_body.g.dart';

@JsonSerializable(includeIfNull: false)
class EditPlanRequestBody {
  @JsonKey(name: 'max_cost')
  final String? maxCost;

  @JsonKey(name: 'max_kwh')
  final String? maxKwh;

  EditPlanRequestBody({
    this.maxCost,
    this.maxKwh,
  });

  factory EditPlanRequestBody.withCost({
    required String maxCost,
  }) {
    return  EditPlanRequestBody(
      maxCost: maxCost,
    );
  }

  factory EditPlanRequestBody.withKwh({
    required String maxKwh,
  }) {
    return EditPlanRequestBody(
      maxKwh: maxKwh,
    );
  }

  factory EditPlanRequestBody.fromJson(Map<String, dynamic> json) =>
      _$EditPlanRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$EditPlanRequestBodyToJson(this);
}