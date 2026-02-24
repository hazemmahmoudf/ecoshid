import 'package:freezed_annotation/freezed_annotation.dart';
import 'category_model.dart';

part 'categories_request.g.dart';

@JsonSerializable()
class CategoriesRequest {
  final String? status;
  final String? message;
  final List<CategoryModel> data;

  CategoriesRequest({
    this.status,
    this.message,
    required this.data,
  });

  factory CategoriesRequest.fromJson(Map<String, dynamic> json) =>
      _$CategoriesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CategoriesRequestToJson(this);
}