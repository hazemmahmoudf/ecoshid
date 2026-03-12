import 'package:ecoshid/feature/devices/data/models/category_model.dart';
import 'package:ecoshid/feature/devices/data/models/location_model.dart';
import 'package:ecoshid/feature/devices/data/models/threshold_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'device_model.g.dart';

@JsonSerializable()
class DeviceModel {
  @JsonKey(name: '_id')
  final String id;

  final String deviceId;
  final String name;
  final String description;

  @JsonKey(name: 'categoryId', fromJson: _categoryFromJson)
  final CategoryModel category;

  final String userId;
  final String status;

  @JsonKey(name: 'location', fromJson: _locationFromJson)
  final LocationModel location;

  final bool isOnline;
  final String createdAt;
  final String updatedAt;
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
    required this.createdAt,
    required this.updatedAt,
    required this.thresholds,
  });

  static CategoryModel _categoryFromJson(dynamic json) {
    if (json == null) {
      return CategoryModel(id: '', name: 'Deleted Category', iconUrl: '');
    }

    if (json is String) {
      return CategoryModel(id: json, name: '', iconUrl: '');
    }

    if (json is Map<String, dynamic>) {
      return CategoryModel(
        id: (json['_id'] ?? json['id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        iconUrl: (json['categoryIcon'] ?? '').toString(),
      );
    }

    return CategoryModel(id: '', name: 'Unknown', iconUrl: '');
  }

  static LocationModel _locationFromJson(dynamic json) {
    if (json == null) {
      return LocationModel(id: '', name: 'No Location');
    }
    if (json is String) {
      return LocationModel(id: json, name: '');
    }
    if (json is Map) {
      return LocationModel(
        id: (json['_id'] ?? json['id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
      );
    }
    return LocationModel(id: '', name: 'Unknown');
  }

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceModelToJson(this);
}
