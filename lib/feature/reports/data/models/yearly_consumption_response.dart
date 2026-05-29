import 'package:json_annotation/json_annotation.dart';

part 'yearly_consumption_response.g.dart';

@JsonSerializable(explicitToJson: true)
class YearlyConsumptionResponse {
  final String? status;
  final String? message;
  final YearlyConsumptionData? data;

  YearlyConsumptionResponse({
    this.status,
    this.message,
    this.data,
  });

  factory YearlyConsumptionResponse.fromJson(Map<String, dynamic> json) =>
      _$YearlyConsumptionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$YearlyConsumptionResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class YearlyConsumptionData {
  final List<YearlyConsumption>? years;

  YearlyConsumptionData({
    this.years,
  });

  factory YearlyConsumptionData.fromJson(Map<String, dynamic> json) =>
      _$YearlyConsumptionDataFromJson(json);

  Map<String, dynamic> toJson() => _$YearlyConsumptionDataToJson(this);
}

@JsonSerializable()
class YearlyConsumption {
  final int? year; // Changed from String? to int? to match API response
  final double? consumption;

  YearlyConsumption({
    this.year,
    this.consumption,
  });

  factory YearlyConsumption.fromJson(Map<String, dynamic> json) =>
      _$YearlyConsumptionFromJson(json);

  Map<String, dynamic> toJson() => _$YearlyConsumptionToJson(this);
}
