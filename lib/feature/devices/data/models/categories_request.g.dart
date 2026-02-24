// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoriesRequest _$CategoriesRequestFromJson(Map<String, dynamic> json) =>
    CategoriesRequest(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>)
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoriesRequestToJson(CategoriesRequest instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
