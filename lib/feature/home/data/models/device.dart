import 'package:json_annotation/json_annotation.dart';

part 'device.g.dart';

@JsonSerializable(explicitToJson: true)
class Device {
  final String id;
  final String name;
  final Location location;
  final String status;
  final Category categoryId;
  final double todayConsumption;

  Device({
    required this.id,
    required this.name,
    required this.location,
    required this.status,
    required this.categoryId,
    required this.todayConsumption,
  });

  factory Device.fromJson(Map<String, dynamic> json) =>
      _$DeviceFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceToJson(this);
}


// 🔵 Location Model
@JsonSerializable()
class Location {
  @JsonKey(name: '_id')
  final String id;
  final String name;

  Location({
    required this.id,
    required this.name,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}


// 🟢 Category Model
@JsonSerializable()
class Category {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String categoryIcon;

  Category({
    required this.id,
    required this.name,
    required this.categoryIcon,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}