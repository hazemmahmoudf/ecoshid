import 'package:json_annotation/json_annotation.dart';
import 'device_recommendation_model.dart';

part 'recommendation_response.g.dart';

@JsonSerializable()
class RecommendationResponse {
  final String status;
  final String message;
  final DeviceRecommendationModel data;

  RecommendationResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory RecommendationResponse.fromJson(Map<String, dynamic> json) =>
      _$RecommendationResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$RecommendationResponseToJson(this);
}