import 'package:freezed_annotation/freezed_annotation.dart';

import 'device_model.dart';
part 'device_response.g.dart';
@JsonSerializable()
class DeviceResponse {
  final String status;
  final String message;
  final DeviceModel data;
  DeviceResponse({
    required this.status,
    required this.message,
    required this.data,
  });
factory DeviceResponse.fromJson(Map<String, dynamic> json) => _$DeviceResponseFromJson(json);
Map<String, dynamic> toJson() => _$DeviceResponseToJson(this);



}