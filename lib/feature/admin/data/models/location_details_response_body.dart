import 'package:json_annotation/json_annotation.dart';
import 'location_data.dart';

part 'location_details_response_body.g.dart';

@JsonSerializable()
class LocationDetailsResponseBody {
  final String status;
  final String message;
  final LocationData data;

  LocationDetailsResponseBody({
    required this.status,
    required this.message,
    required this.data,
  });

  factory LocationDetailsResponseBody.fromJson(Map<String, dynamic> json) =>
      _$LocationDetailsResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$LocationDetailsResponseBodyToJson(this);
}
