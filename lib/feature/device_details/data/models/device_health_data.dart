import 'package:ecoshid/feature/admin/data/models/category_data.dart';
import 'package:ecoshid/feature/admin/data/models/location_data.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/shared/models/device_model.dart';
import 'analyze_reading_model.dart';
import 'health_model.dart';

part 'device_health_data.g.dart';

@JsonSerializable()
class DeviceHealthData {
  @JsonKey(fromJson: _deviceFromJson)
  final DeviceModel device;

  @JsonKey(fromJson: _healthFromJson)
  final HealthModel health;

  @JsonKey(defaultValue: [])
  final List<AnalyzeReadingModel> analyzeReadings;

  @JsonKey(defaultValue: 'No recommendation available.')
  final String recommendation;

  DeviceHealthData({
    required this.device,
    required this.health,
    required this.analyzeReadings,
    required this.recommendation,
  });

  static DeviceModel _deviceFromJson(dynamic json) => json == null
      ? DeviceModel(
          id: '',
          deviceId: '',
          name: '',
          description: '',
          category: CategoryData(id: '', name: '', categoryIcon: '', createdAt: '', updatedAt: '', version: 0),
          userId: '',
          status: '',
          location: LocationData(id: '', name: '', createdAt: '', updatedAt: '', version: 0),
          isOnline: false,
          createdAt: '',
          updatedAt: '',
          thresholds: null,
        )
      : DeviceModel.fromJson(json as Map<String, dynamic>);

  static HealthModel _healthFromJson(dynamic json) => json == null
      ? HealthModel(readingsStatus: '', message: '', isOnline: false)
      : HealthModel.fromJson(json as Map<String, dynamic>);

  factory DeviceHealthData.fromJson(Map<String, dynamic> json) => _$DeviceHealthDataFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceHealthDataToJson(this);
}
