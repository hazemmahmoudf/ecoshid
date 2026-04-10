import 'package:ecoshid/feature/devices/data/models/device_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'device_status_response.g.dart';
@JsonSerializable()
class DeviceStatusResponse {
  final String status;
  final String message;
  final DeviceModel data;
  DeviceStatusResponse({
    required this.status,
    required this.message,
    required this.data,
  });
  factory DeviceStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$DeviceStatusResponseFromJson(json);


}