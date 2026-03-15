// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_details_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryDetailsResponseBody _$CategoryDetailsResponseBodyFromJson(
  Map<String, dynamic> json,
) => CategoryDetailsResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  data: CategoryData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CategoryDetailsResponseBodyToJson(
  CategoryDetailsResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
