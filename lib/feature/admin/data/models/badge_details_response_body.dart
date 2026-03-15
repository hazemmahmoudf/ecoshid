import 'package:json_annotation/json_annotation.dart';
import 'badge_data.dart';

part 'badge_details_response_body.g.dart';

@JsonSerializable()
class BadgeDetailsResponseBody {
  final String status;
  final String message;
  final BadgeData data;

  BadgeDetailsResponseBody({
    required this.status,
    required this.message,
    required this.data,
  });

  factory BadgeDetailsResponseBody.fromJson(Map<String, dynamic> json) =>
      _$BadgeDetailsResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$BadgeDetailsResponseBodyToJson(this);
}
