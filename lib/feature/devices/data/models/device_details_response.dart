import 'package:json_annotation/json_annotation.dart';
import 'device_model.dart';

part 'device_details_response.g.dart';

@JsonSerializable()
class DeviceDetailsResponse {
  final String status;
  final String message;
  final DeviceModel data;

  DeviceDetailsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory DeviceDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$DeviceDetailsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceDetailsResponseToJson(this);
}