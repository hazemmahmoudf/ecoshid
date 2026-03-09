import 'package:json_annotation/json_annotation.dart';

part 'add_category_response_body.g.dart';

@JsonSerializable(explicitToJson: true)
class AddCategoryResponseBody {
  final String status;
  final String message;
  final CategoryData data;

  AddCategoryResponseBody({
    required this.status,
    required this.message,
    required this.data,
  });

  factory AddCategoryResponseBody.fromJson(Map<String, dynamic> json) =>
      _$AddCategoryResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$AddCategoryResponseBodyToJson(this);
}

@JsonSerializable()
class CategoryData {
  final String name;
  final String icon;

  @JsonKey(name: '_id')
  final String id;

  final String createdAt;
  final String updatedAt;

  @JsonKey(name: '__v')
  final int version;

  CategoryData({
    required this.name,
    required this.icon,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDataToJson(this);
}