import 'package:json_annotation/json_annotation.dart';

part 'device.g.dart';

@JsonSerializable(explicitToJson: true)
class Device {
  @JsonKey(defaultValue: '')
  final String id;
  
  @JsonKey(defaultValue: 'Unnamed Device')
  final String name;
  
  final Location? location;
  
  @JsonKey(defaultValue: 'OFF')
  final String status;
  
  @JsonKey(name: 'categoryId')
  final Category? category;
  
  @JsonKey(defaultValue: 0)
  final num todayConsumption;

  Device({
    required this.id,
    required this.name,
    this.location,
    required this.status,
    this.category,
    required this.todayConsumption,
  });

  factory Device.fromJson(Map<String, dynamic> json) =>
      _$DeviceFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceToJson(this);
}

// 🔵 Location Model
@JsonSerializable()
class Location {
  @JsonKey(name: '_id', defaultValue: '')
  final String id;
  
  @JsonKey(defaultValue: 'Unknown Location')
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
  @JsonKey(name: '_id', defaultValue: '')
  final String id;
  
  @JsonKey(defaultValue: 'Unknown Category')
  final String name;
  
  @JsonKey(defaultValue: '')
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
