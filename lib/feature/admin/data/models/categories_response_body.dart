import 'package:json_annotation/json_annotation.dart';

part 'categories_response_body.g.dart';

@JsonSerializable(explicitToJson: true)
class CategoriesResponseBody {
  final String status;
  final String message;
  final int totalElements;
  final List<CategoryData> data;

  CategoriesResponseBody({
    required this.status,
    required this.message,
    required this.totalElements,
    required this.data,
  });

  factory CategoriesResponseBody.fromJson(Map<String, dynamic> json) =>
      _$CategoriesResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$CategoriesResponseBodyToJson(this);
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