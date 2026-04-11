import 'package:ecoshid/feature/admin/data/models/category_data.dart';
import 'package:ecoshid/feature/admin/data/models/location_data.dart';
import 'package:ecoshid/feature/devices/data/models/threshold_model.dart';
import 'package:json_annotation/json_annotation.dart';

import 'last_reading_model.dart';

part 'device_model.g.dart';

@JsonSerializable()
class DeviceModel {
  @JsonKey(name: '_id', defaultValue: '')
  final String id;

  @JsonKey(defaultValue: '')
  final String deviceId;

  @JsonKey(defaultValue: 'Unnamed Device')
  final String name;

  @JsonKey(defaultValue: '')
  final String description;

  @JsonKey(name: 'categoryId', fromJson: _categoryFromJson)
  final CategoryData category;

  @JsonKey(defaultValue: '')
  final String userId;

  @JsonKey(defaultValue: 'OFF')
  final String status;

  @JsonKey(name: 'location', fromJson: _locationFromJson)
  final LocationData location;

  @JsonKey(name: 'lastReading')
  final LastReadingModel? lastReading;

  @JsonKey(defaultValue: false)
  final bool isOnline;

  @JsonKey(defaultValue: '')
  final String createdAt;

  @JsonKey(defaultValue: '')
  final String updatedAt;

  @JsonKey(name: 'thresholds')
  final ThresholdsModel? thresholds;

  DeviceModel({
    required this.id,
    required this.deviceId,
    required this.name,
    required this.description,
    required this.category,
    required this.userId,
    required this.status,
    required this.location,
    required this.isOnline,
    required this.createdAt,
    required this.updatedAt,
    this.thresholds,
    this.lastReading,
  });

  static CategoryData _categoryFromJson(dynamic json) {
    if (json == null) return CategoryData(id: '', name: 'Deleted Category', categoryIcon: '', createdAt: '', updatedAt: '', version: 0);
    if (json is String) return CategoryData(id: json, name: 'Loading...', categoryIcon: '', createdAt: '', updatedAt: '', version: 0);
    if (json is Map<String, dynamic>) {
      return CategoryData(
        id: (json['_id'] ?? json['id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        categoryIcon: (json['categoryIcon'] ?? '').toString(),
        createdAt: (json['createdAt'] ?? '').toString(),
        updatedAt: (json['updatedAt'] ?? '').toString(),
        version: (json['__v'] ?? 0) as int,
      );
    }
    return CategoryData(id: '', name: 'Unknown', categoryIcon: '', createdAt: '', updatedAt: '', version: 0);
  }

  static LocationData _locationFromJson(dynamic json) {
    if (json == null) return LocationData(id: '', name: 'No Location', createdAt: '', updatedAt: '', version: 0);
    if (json is String) return LocationData(id: json, name: 'Loading...', createdAt: '', updatedAt: '', version: 0);
    if (json is Map) {
      return LocationData(
        id: (json['_id'] ?? json['id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        createdAt: (json['createdAt'] ?? '').toString(),
        updatedAt: (json['updatedAt'] ?? '').toString(),
        version: (json['__v'] ?? 0) as int,
      );
    }
    return LocationData(id: '', name: 'Unknown', createdAt: '', updatedAt: '', version: 0);
  }

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceModelToJson(this);
}
