import 'package:json_annotation/json_annotation.dart';

part 'badge_data.g.dart';

@JsonSerializable()
class BadgeData {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String description;
  final String badgeIcon;
  final String createdAt;
  final String updatedAt;

  @JsonKey(name: '__v')
  final int version;

  BadgeData({
    required this.id,
    required this.name,
    required this.description,
    required this.badgeIcon,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory BadgeData.fromJson(Map<String, dynamic> json) =>
      _$BadgeDataFromJson(json);

  Map<String, dynamic> toJson() => _$BadgeDataToJson(this);
}
