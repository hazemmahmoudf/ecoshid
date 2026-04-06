import 'package:ecoshid/feature/devices/data/models/threshold_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'add_device_request.g.dart';

@JsonSerializable()
class AddDeviceRequest {
  final String name;
  final String description;
  final String categoryId;

  @JsonKey(name: 'location')
  final String locationId;

  final ThresholdsModel thresholds;

  AddDeviceRequest({
    required this.name,
    required this.description,
    required this.categoryId,
    required this.locationId,
    required this.thresholds,
  });

  factory AddDeviceRequest.fromJson(Map<String, dynamic> json) =>
      _$AddDeviceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddDeviceRequestToJson(this);
}



