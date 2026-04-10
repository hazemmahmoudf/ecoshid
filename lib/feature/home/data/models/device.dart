import 'package:json_annotation/json_annotation.dart';

part 'device.g.dart';

@JsonSerializable()
class Device {
  final String id;
  final String name;
  final String location;
  final String status;
  final String categoryId;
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