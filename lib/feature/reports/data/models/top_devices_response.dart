import 'package:json_annotation/json_annotation.dart';

part 'top_devices_response.g.dart';

@JsonSerializable(explicitToJson: true)
class TopDevicesResponse {
  final String? status;
  final String? message;
  final TopDevicesData? data;

  TopDevicesResponse({
    this.status,
    this.message,
    this.data,
  });

  factory TopDevicesResponse.fromJson(Map<String, dynamic> json) =>
      _$TopDevicesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TopDevicesResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class TopDevicesData {
  final String? month;
  final List<TopDevice>? devices;

  TopDevicesData({
    this.month,
    this.devices,
  });

  factory TopDevicesData.fromJson(Map<String, dynamic> json) =>
      _$TopDevicesDataFromJson(json);

  Map<String, dynamic> toJson() => _$TopDevicesDataToJson(this);
}

@JsonSerializable()
class TopDevice {
  final String? name;
  final double? percentage;

  TopDevice({
    this.name,
    this.percentage,
  });

  factory TopDevice.fromJson(Map<String, dynamic> json) =>
      _$TopDeviceFromJson(json);

  Map<String, dynamic> toJson() => _$TopDeviceToJson(this);
}
