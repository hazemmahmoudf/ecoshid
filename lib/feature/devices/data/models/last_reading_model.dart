import 'package:json_annotation/json_annotation.dart';

part 'last_reading_model.g.dart';

@JsonSerializable()
class LastReadingModel {
  final String timestamp;
  final double voltage;
  final double current;
  final double power;
  final double todayConsumption;
  final double todayEstimatedCost;

  LastReadingModel({
    required this.timestamp,
    required this.voltage,
    required this.current,
    required this.power,
    required this.todayConsumption,
    required this.todayEstimatedCost,
  });

  factory LastReadingModel.fromJson(Map<String, dynamic> json) =>
      _$LastReadingModelFromJson(json);

  Map<String, dynamic> toJson() => _$LastReadingModelToJson(this);
}