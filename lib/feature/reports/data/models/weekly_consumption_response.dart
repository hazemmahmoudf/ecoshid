import 'package:json_annotation/json_annotation.dart';

part 'weekly_consumption_response.g.dart';

@JsonSerializable(explicitToJson: true)
class WeeklyConsumptionResponse {
  final String? status;
  final String? message;
  final WeeklyConsumptionData? data;

  WeeklyConsumptionResponse({
    this.status,
    this.message,
    this.data,
  });

  factory WeeklyConsumptionResponse.fromJson(Map<String, dynamic> json) =>
      _$WeeklyConsumptionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$WeeklyConsumptionResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class WeeklyConsumptionData {
  final String? month;
  final List<WeeklyConsumption>? weeks;

  WeeklyConsumptionData({
    this.month,
    this.weeks,
  });

  factory WeeklyConsumptionData.fromJson(Map<String, dynamic> json) =>
      _$WeeklyConsumptionDataFromJson(json);

  Map<String, dynamic> toJson() => _$WeeklyConsumptionDataToJson(this);
}

@JsonSerializable()
class WeeklyConsumption {
  final int? week;
  final double? consumption;
  final double? cost;

  WeeklyConsumption({
    this.week,
    this.consumption,
    this.cost,
  });

  factory WeeklyConsumption.fromJson(Map<String, dynamic> json) =>
      _$WeeklyConsumptionFromJson(json);

  Map<String, dynamic> toJson() => _$WeeklyConsumptionToJson(this);
}
