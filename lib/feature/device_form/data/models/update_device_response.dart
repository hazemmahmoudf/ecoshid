import 'package:json_annotation/json_annotation.dart';

import '../../../../core/shared/models/device_model.dart';

part 'update_device_response.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateDeviceResponse {
  final String status;
  final String message;
  final DeviceModel data;

  UpdateDeviceResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory UpdateDeviceResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateDeviceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateDeviceResponseToJson(this);
}
