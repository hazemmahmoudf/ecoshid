import 'package:json_annotation/json_annotation.dart';
import 'badge_data.dart';

part 'update_badge_response_body.g.dart';

@JsonSerializable()
class UpdateBadgeResponseBody {
  final String status;
  final String message;
  final BadgeData data;

  UpdateBadgeResponseBody({
    required this.status,
    required this.message,
    required this.data,
  });

  factory UpdateBadgeResponseBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateBadgeResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateBadgeResponseBodyToJson(this);
}
