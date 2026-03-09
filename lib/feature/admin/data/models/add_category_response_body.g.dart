// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_category_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddCategoryResponseBody _$AddCategoryResponseBodyFromJson(
  Map<String, dynamic> json,
) => AddCategoryResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  data: CategoryData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AddCategoryResponseBodyToJson(
  AddCategoryResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data.toJson(),
};

CategoryData _$CategoryDataFromJson(Map<String, dynamic> json) => CategoryData(
  name: json['name'] as String,
  icon: json['icon'] as String,
  id: json['_id'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  version: (json['__v'] as num).toInt(),
);

Map<String, dynamic> _$CategoryDataToJson(CategoryData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'icon': instance.icon,
      '_id': instance.id,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.version,
    };
