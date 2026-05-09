import 'package:json_annotation/json_annotation.dart';

part 'threshold_model.g.dart';

@JsonSerializable()
class ThresholdsModel {
  @JsonKey(defaultValue: 0)
  final num maxVoltage;
  @JsonKey(defaultValue: 0)
  final num minVoltage;
  @JsonKey(defaultValue: 0)
  final num maxCurrent;
  @JsonKey(defaultValue: 0)
  final num minCurrent;
  @JsonKey(defaultValue: 0)
  final num maxPower;

  ThresholdsModel({
    required this.maxVoltage,
    required this.minVoltage,
    required this.maxCurrent,
    required this.minCurrent,
    required this.maxPower,
  });

  factory ThresholdsModel.fromJson(Map<String, dynamic> json) =>
      _$ThresholdsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ThresholdsModelToJson(this);
}
