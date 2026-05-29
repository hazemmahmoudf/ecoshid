import 'package:json_annotation/json_annotation.dart';

part 'month_usage_response.g.dart';

@JsonSerializable()
class MonthUsageResponse {
  final String? status;
  final String? message;
  final MonthUsageData? data;

  MonthUsageResponse({
    this.status,
    this.message,
    this.data,
  });

  factory MonthUsageResponse.fromJson(Map<String, dynamic> json) =>
      _$MonthUsageResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MonthUsageResponseToJson(this);
}

@JsonSerializable()
class MonthUsageData {
  final String? month;
  final double? consumedKwh;
  final double? maxKwh;
  final double? usagePercent;
  final double? cost;
  final double? remainingKwh;

  MonthUsageData({
    this.month,
    this.consumedKwh,
    this.maxKwh,
    this.usagePercent,
    this.cost,
    this.remainingKwh,
  });

  factory MonthUsageData.fromJson(Map<String, dynamic> json) =>
      _$MonthUsageDataFromJson(json);

  Map<String, dynamic> toJson() => _$MonthUsageDataToJson(this);
}
