import 'package:json_annotation/json_annotation.dart';

part 'last_reading_model.g.dart';

@JsonSerializable()
class LastReadingModel {
  @JsonKey(defaultValue: '')
  final String timestamp;
  
  @JsonKey(defaultValue: 0)
  final num voltage;
  
  @JsonKey(defaultValue: 0)
  final num current;
  
  @JsonKey(defaultValue: 0)
  final num power;
  
  @JsonKey(defaultValue: 0)
  final num todayConsumption;
  
  @JsonKey(defaultValue: 0)
  final num todayEstimatedCost;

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
