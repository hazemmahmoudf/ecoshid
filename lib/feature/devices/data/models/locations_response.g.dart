// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locations_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationsResponse _$LocationsResponseFromJson(Map<String, dynamic> json) =>
    LocationsResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      totalElements: (json['totalElements'] as num).toInt(),
      locations: (json['data'] as List<dynamic>)
          .map((e) => LocationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LocationsResponseToJson(LocationsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'totalElements': instance.totalElements,
      'data': instance.locations,
    };
