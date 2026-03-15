import 'package:json_annotation/json_annotation.dart';
import 'location_data.dart';

part 'add_location_response_body.g.dart';

@JsonSerializable(explicitToJson: true)
class AddLocationResponseBody {
  final String status;
  final String message;
  final LocationData data;

  AddLocationResponseBody({
    required this.status,
    required this.message,
    required this.data,
  });

  factory AddLocationResponseBody.fromJson(Map<String, dynamic> json) =>
      _$AddLocationResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$AddLocationResponseBodyToJson(this);
}
