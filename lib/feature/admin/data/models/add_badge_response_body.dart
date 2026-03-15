import 'package:json_annotation/json_annotation.dart';
import 'badge_data.dart';

part 'add_badge_response_body.g.dart';

@JsonSerializable(explicitToJson: true)
class AddBadgeResponseBody {
  final String status;
  final String message;
  final BadgeData data;

  AddBadgeResponseBody({
    required this.status,
    required this.message,
    required this.data,
  });

  factory AddBadgeResponseBody.fromJson(Map<String, dynamic> json) =>
      _$AddBadgeResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$AddBadgeResponseBodyToJson(this);
}
