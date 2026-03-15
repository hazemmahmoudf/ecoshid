import 'package:json_annotation/json_annotation.dart';
import 'category_data.dart';

part 'update_category_response_body.g.dart';

@JsonSerializable()
class UpdateCategoryResponseBody {
  final String status;
  final String message;
  final CategoryData data;

  UpdateCategoryResponseBody({
    required this.status,
    required this.message,
    required this.data,
  });

  factory UpdateCategoryResponseBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateCategoryResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateCategoryResponseBodyToJson(this);
}