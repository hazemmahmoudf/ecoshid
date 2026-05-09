import 'package:freezed_annotation/freezed_annotation.dart';
import 'device_model.dart';

part 'device_status_response.g.dart';

@JsonSerializable(explicitToJson: true)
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

  Map<String, dynamic> toJson() => _$DeviceStatusResponseToJson(this);
}
