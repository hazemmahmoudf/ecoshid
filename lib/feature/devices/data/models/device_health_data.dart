import 'package:freezed_annotation/freezed_annotation.dart';

import 'analyze_reading_model.dart';
import 'device_model.dart';
import 'health_model.dart';

part 'device_health_data.g.dart';
@JsonSerializable()
class DeviceHealthData {
  final DeviceModel device;
  final HealthModel health;
  final List<AnalyzeReadingModel> analyzeReadings;
  final String recommendation;

  DeviceHealthData({
    required this.device,
    required this.health,
    required this.analyzeReadings,
    required this.recommendation,
  });

  factory DeviceHealthData.fromJson(Map<String, dynamic> json) =>
      _$DeviceHealthDataFromJson(json);
}