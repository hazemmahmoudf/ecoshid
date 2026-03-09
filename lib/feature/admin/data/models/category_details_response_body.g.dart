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

CategoryData _$CategoryDataFromJson(Map<String, dynamic> json) => CategoryData(
  id: json['_id'] as String,
  name: json['name'] as String,
  icon: json['icon'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  version: (json['__v'] as num).toInt(),
);

Map<String, dynamic> _$CategoryDataToJson(CategoryData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.version,
    };
