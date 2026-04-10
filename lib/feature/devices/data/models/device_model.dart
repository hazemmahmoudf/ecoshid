import 'package:ecoshid/feature/admin/data/models/category_data.dart';
import 'package:ecoshid/feature/admin/data/models/location_data.dart';
import 'package:ecoshid/feature/devices/data/models/threshold_model.dart';
import 'package:json_annotation/json_annotation.dart';

import 'last_reading_model.dart';

part 'device_model.g.dart';

@JsonSerializable()
class DeviceModel {
  @JsonKey(name: '_id')
  final String id;
  final String deviceId;
  final String name;
  final String description;
  @JsonKey(name: 'categoryId', fromJson: _categoryFromJson)
  final CategoryData category;
  final String userId;
  final String status;
  @JsonKey(name: 'location', fromJson: _locationFromJson)
  final LocationData location;
  @JsonKey(name: 'lastReading')
  final LastReadingModel? lastReading;
  final bool isOnline;
  final String? createdAt;
  final String? updatedAt;
  final ThresholdsModel thresholds;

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
     this.createdAt,
     this.updatedAt,
    required this.thresholds, this.lastReading,
  });

  static CategoryData _categoryFromJson(dynamic json) {
    if (json == null) {
      return CategoryData(id: '', name: 'Deleted Category', categoryIcon: '',
          createdAt: '', updatedAt: '', version: 0);
    }

    if (json is String) {
      return CategoryData(id: json, name: '', categoryIcon: '',
          createdAt: '', updatedAt: '', version: 0);
    }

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

    return CategoryData(id: '', name: 'Unknown',
    categoryIcon: '', createdAt: '', updatedAt: '', version: 0);
  }

  static LocationData _locationFromJson(dynamic json) {
    if (json == null) {
      return LocationData(id: '', name: 'No Location',
      createdAt: '', updatedAt: '', version: 0);
    }
    if (json is String) {
      return LocationData(id: json, name: '',
      createdAt: '', updatedAt: '', version: 0);
    }
    if (json is Map) {
      return LocationData(
        id: (json['_id'] ?? json['id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        createdAt: (json['createdAt'] ?? '').toString(),
        updatedAt: (json['updatedAt'] ?? '').toString(),
version: 0
      );
    }
    return LocationData(id: '', name: 'Unknown',
    createdAt: '', updatedAt: '', version: 0);
  }

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceModelToJson(this);
}
