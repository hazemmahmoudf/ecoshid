import 'package:ecoshid/feature/devices/data/models/threshold_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_device_request.g.dart';

@JsonSerializable(includeIfNull: false)
class UpdateDeviceRequest {
  final String? name;
  final String? description;
  final String? categoryId;

  @JsonKey(name: 'location')
  final String? locationId;

  final ThresholdsModel? thresholds;

  UpdateDeviceRequest({
    this.name,
    this.description,
    this.categoryId,
    this.locationId,
    this.thresholds,
  });

  factory UpdateDeviceRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateDeviceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateDeviceRequestToJson(this);
}