import 'package:json_annotation/json_annotation.dart';

part 'badge_model.g.dart';

@JsonSerializable()
class BadgeModel {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String description;
  @JsonKey(name: 'badgeIcon')
  final String image;

  BadgeModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
  });

  factory BadgeModel.fromJson(Map<String, dynamic> json) =>
      _$BadgeModelFromJson(json);

  Map<String, dynamic> toJson() => _$BadgeModelToJson(this);
}