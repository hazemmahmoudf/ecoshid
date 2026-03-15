import 'package:json_annotation/json_annotation.dart';
import 'category_data.dart';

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