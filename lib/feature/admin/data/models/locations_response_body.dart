import 'package:json_annotation/json_annotation.dart';
import 'location_data.dart';

part 'locations_response_body.g.dart';

@JsonSerializable(explicitToJson: true)
class LocationsResponseBody {
  final String status;
  final String message;
  final int totalElements;
  final List<LocationData> data;

  LocationsResponseBody({
    required this.status,
    required this.message,
    required this.totalElements,
    required this.data,
  });

  factory LocationsResponseBody.fromJson(Map<String, dynamic> json) =>
      _$LocationsResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$LocationsResponseBodyToJson(this);
}
