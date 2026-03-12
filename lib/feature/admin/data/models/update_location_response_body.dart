import 'package:json_annotation/json_annotation.dart';
import 'location_data.dart';

part 'update_location_response_body.g.dart';

@JsonSerializable()
class UpdateLocationResponseBody {
  final String status;
  final String message;
  final LocationData data;

  UpdateLocationResponseBody({
    required this.status,
    required this.message,
    required this.data,
  });

  factory UpdateLocationResponseBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateLocationResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateLocationResponseBodyToJson(this);
}
