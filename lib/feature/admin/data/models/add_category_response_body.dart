import 'package:json_annotation/json_annotation.dart';
import 'category_data.dart';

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