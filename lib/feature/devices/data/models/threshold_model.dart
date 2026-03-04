import 'package:freezed_annotation/freezed_annotation.dart';
part 'threshold_model.g.dart';
@JsonSerializable()
class ThresholdsModel {
  final int maxVoltage;
  final int minVoltage;
  final int maxCurrent;
  final int minCurrent;
  final int maxPower;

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