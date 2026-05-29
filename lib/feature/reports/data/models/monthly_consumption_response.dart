import 'package:json_annotation/json_annotation.dart';

part 'monthly_consumption_response.g.dart';

@JsonSerializable(explicitToJson: true)
class MonthlyConsumptionResponse {
  final String? status;
  final String? message;
  final MonthlyConsumptionData? data;

  MonthlyConsumptionResponse({
    this.status,
    this.message,
    this.data,
  });

  factory MonthlyConsumptionResponse.fromJson(Map<String, dynamic> json) =>
      _$MonthlyConsumptionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MonthlyConsumptionResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MonthlyConsumptionData {
  final String? year;
  final List<MonthlyConsumption>? months;

  MonthlyConsumptionData({
    this.year,
    this.months,
  });

  factory MonthlyConsumptionData.fromJson(Map<String, dynamic> json) =>
      _$MonthlyConsumptionDataFromJson(json);

  Map<String, dynamic> toJson() => _$MonthlyConsumptionDataToJson(this);
}

@JsonSerializable()
class MonthlyConsumption {
  final String? month;
  final double? consumption;

  MonthlyConsumption({
    this.month,
    this.consumption,
  });

  factory MonthlyConsumption.fromJson(Map<String, dynamic> json) =>
      _$MonthlyConsumptionFromJson(json);

  Map<String, dynamic> toJson() => _$MonthlyConsumptionToJson(this);
}
