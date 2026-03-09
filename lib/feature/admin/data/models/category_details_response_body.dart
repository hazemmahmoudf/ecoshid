import 'package:json_annotation/json_annotation.dart';

part 'category_details_response_body.g.dart';

@JsonSerializable()
class CategoryDetailsResponseBody {
  final String status;
  final String message;
  final CategoryData data;

  CategoryDetailsResponseBody({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CategoryDetailsResponseBody.fromJson(Map<String, dynamic> json) =>
      _$CategoryDetailsResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDetailsResponseBodyToJson(this);
}

@JsonSerializable()
class CategoryData {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String icon;
  final String createdAt;
  final String updatedAt;

  @JsonKey(name: '__v')
  final int version;

  CategoryData({
    required this.id,
    required this.name,
    required this.icon,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDataToJson(this);
}