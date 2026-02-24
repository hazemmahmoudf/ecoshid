import 'package:json_annotation/json_annotation.dart';

part 'device_model.g.dart';

@JsonSerializable()

class DeviceModel {
  @JsonKey(name: '_id')

  final String id;

  final String deviceId;

  final String name;

  final String description;

  final String categoryId;

  final String userId;

  final String status;

  final String location;

  final bool isOnline;

  final String createdAt;

  final String updatedAt;

  final Thresholds thresholds;

  DeviceModel({
    required this.id,
    required this.deviceId,
    required this.name,
    required this.description,
    required this.categoryId,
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

@JsonSerializable()

class Thresholds {

  final int maxVoltage;

  final int minVoltage;

  final int maxCurrent;

  final int minCurrent;

  final int maxPower;
  Thresholds({
    required this.maxVoltage,
    required this.minVoltage,
    required this.maxCurrent,
    required this.minCurrent,
    required this.maxPower,
  });
  factory Thresholds.fromJson(Map<String, dynamic> json) =>
      _$ThresholdsFromJson(json);

  Map<String, dynamic> toJson() => _$ThresholdsToJson(this);
}


@JsonSerializable()
class DevicesResponse {
  final String? status;
  final String? message;
  final List<DeviceModel> data;


  DevicesResponse({
    this.status,
    this.message,
    required this. data,
  }) ;

  factory DevicesResponse.fromJson(Map<String, dynamic> json) => _$DevicesResponseFromJson(json);
}

@JsonSerializable()
class AddDeviceResponse {
  final String? status;
  final String? message;
  final DeviceData data;


  AddDeviceResponse({
    this.status,
    this.message,
   required this.data,
  });

  factory AddDeviceResponse.fromJson(Map<String, dynamic> json) =>
      _$AddDeviceResponseFromJson(json);


}

@JsonSerializable()
class DeviceData {
  final String deviceId;
  final String apiKey;

  DeviceData({required this.deviceId, required this.apiKey});
  factory DeviceData.fromJson(Map<String, dynamic> json) => _$DeviceDataFromJson(json);
  Map<String, dynamic> toJson() => _$DeviceDataToJson(this);
}