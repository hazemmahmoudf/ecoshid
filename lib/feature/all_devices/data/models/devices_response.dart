import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/shared/models/device_model.dart';

part 'devices_response.g.dart';

@JsonSerializable()
class DevicesResponse {
  final String? status;
  final String? message;
  final int totalElements;
  final List<DeviceModel> data;


  DevicesResponse({
    this.status,
    this.message,
    required this.totalElements,
    required this. data,
  }) ;

  factory DevicesResponse.fromJson(Map<String, dynamic> json) => _$DevicesResponseFromJson(json);
}
