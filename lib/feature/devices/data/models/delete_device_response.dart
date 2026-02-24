
import 'package:freezed_annotation/freezed_annotation.dart';
part 'delete_device_response.g.dart';
@JsonSerializable()
class DeleteDeviceResponse {
  final String status;
  final String message;
  DeleteDeviceResponse(this.status, this.message);
  factory DeleteDeviceResponse.fromJson(Map<String, dynamic> json)=>_$DeleteDeviceResponseFromJson(json);
  Map<String, dynamic> toJson() => _$DeleteDeviceResponseToJson(this);

}