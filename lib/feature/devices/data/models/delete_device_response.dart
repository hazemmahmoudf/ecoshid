import 'package:json_annotation/json_annotation.dart';

part 'delete_device_response.g.dart';

@JsonSerializable()
class DeleteDeviceResponse {
  final String status;
  final String message;

  DeleteDeviceResponse({
    required this.status,
    required this.message,
  });

  factory DeleteDeviceResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteDeviceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteDeviceResponseToJson(this);
}