// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoriesResponseBody _$CategoriesResponseBodyFromJson(
  Map<String, dynamic> json,
) => CategoriesResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  totalElements: (json['totalElements'] as num).toInt(),
  data: (json['data'] as List<dynamic>)
      .map((e) => CategoryData.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CategoriesResponseBodyToJson(
  CategoriesResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'totalElements': instance.totalElements,
  'data': instance.data.map((e) => e.toJson()).toList(),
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
