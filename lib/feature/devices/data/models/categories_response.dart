import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';

part 'categories_response.g.dart';

@JsonSerializable()
class CategoriesResponse {
  final String status;
  final String message;
  final int totalElements;

  @JsonKey(name: 'data')
  final List<CategoryModel> categories;

  CategoriesResponse({
    required this.status,
    required this.message,
    required this.totalElements,
    required this.categories,
  });

  factory CategoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoriesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CategoriesResponseToJson(this);
}