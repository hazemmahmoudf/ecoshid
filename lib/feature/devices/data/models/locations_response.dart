import 'package:json_annotation/json_annotation.dart';
import 'location_model.dart';

part 'locations_response.g.dart';

@JsonSerializable()
class LocationsResponse {
  final String status;
  final String message;
  final int totalElements;

  @JsonKey(name: 'data')
  final List<LocationModel> locations;

  LocationsResponse({
    required this.status,
    required this.message,
    required this.totalElements,
    required this.locations,
  });

  factory LocationsResponse.fromJson(Map<String, dynamic> json) =>
      _$LocationsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LocationsResponseToJson(this);
}