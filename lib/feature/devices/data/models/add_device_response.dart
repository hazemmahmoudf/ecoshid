import 'package:json_annotation/json_annotation.dart';

part 'add_device_response.g.dart';

@JsonSerializable()
class AddDeviceResponse {
  final String status;
  final String message;
  final AddDeviceData data;

  AddDeviceResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory AddDeviceResponse.fromJson(Map<String, dynamic> json) =>
      _$AddDeviceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AddDeviceResponseToJson(this);
}

@JsonSerializable()
class AddDeviceData {
  final String deviceId;
  final String apiKey;

  AddDeviceData({
    required this.deviceId,
    required this.apiKey,
  });

  factory AddDeviceData.fromJson(Map<String, dynamic> json) =>
      _$AddDeviceDataFromJson(json);

  Map<String, dynamic> toJson() => _$AddDeviceDataToJson(this);
}