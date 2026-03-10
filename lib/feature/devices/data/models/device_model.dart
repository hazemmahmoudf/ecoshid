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
  @JsonKey(name: 'categoryId')
  final CategoryModel category;

  final String userId;

  final String status;
  @JsonKey(name: 'location')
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

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceModelToJson(this);
}
