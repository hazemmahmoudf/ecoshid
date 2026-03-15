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
