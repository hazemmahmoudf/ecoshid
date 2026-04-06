// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_category_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateCategoryResponseBody _$UpdateCategoryResponseBodyFromJson(
  Map<String, dynamic> json,
) => UpdateCategoryResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  data: CategoryData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UpdateCategoryResponseBodyToJson(
  UpdateCategoryResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
