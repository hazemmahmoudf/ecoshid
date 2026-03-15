import 'package:json_annotation/json_annotation.dart';
import 'badge_data.dart';

part 'badges_response_body.g.dart';

@JsonSerializable(explicitToJson: true)
class BadgesResponseBody {
  final String status;
  final String message;
  @JsonKey(name: 'total')
  final int totalElements;
  final List<BadgeData> data;

  BadgesResponseBody({
    required this.status,
    required this.message,
    required this.totalElements,
    required this.data,
  });

  factory BadgesResponseBody.fromJson(Map<String, dynamic> json) =>
      _$BadgesResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$BadgesResponseBodyToJson(this);
}
