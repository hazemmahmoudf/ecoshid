import 'package:freezed_annotation/freezed_annotation.dart';

import 'device_health_data.dart';
part 'device_health_response.g.dart';
@JsonSerializable()
class DeviceHealthResponse {
  final String status;
  final String message;
  final DeviceHealthData data;

  DeviceHealthResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory DeviceHealthResponse.fromJson(Map<String, dynamic> json) =>
      _$DeviceHealthResponseFromJson(json);
}