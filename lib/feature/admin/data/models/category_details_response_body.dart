import 'package:json_annotation/json_annotation.dart';
import 'category_data.dart';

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