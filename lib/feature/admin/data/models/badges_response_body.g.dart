// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'badges_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BadgesResponseBody _$BadgesResponseBodyFromJson(Map<String, dynamic> json) =>
    BadgesResponseBody(
      status: json['status'] as String,
      message: json['message'] as String,
      totalElements: (json['total'] as num).toInt(),
      data: (json['data'] as List<dynamic>)
          .map((e) => BadgeData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BadgesResponseBodyToJson(BadgesResponseBody instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'total': instance.totalElements,
      'data': instance.data.map((e) => e.toJson()).toList(),
    };
