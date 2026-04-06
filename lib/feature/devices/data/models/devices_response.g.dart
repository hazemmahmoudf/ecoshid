// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'devices_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DevicesResponse _$DevicesResponseFromJson(Map<String, dynamic> json) =>
    DevicesResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      totalElements: (json['totalElements'] as num).toInt(),
      data: (json['data'] as List<dynamic>)
          .map((e) => DeviceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DevicesResponseToJson(DevicesResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'totalElements': instance.totalElements,
      'data': instance.data,
    };
