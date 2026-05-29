// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_devices_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TopDevicesResponse _$TopDevicesResponseFromJson(Map<String, dynamic> json) =>
    TopDevicesResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : TopDevicesData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TopDevicesResponseToJson(TopDevicesResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

TopDevicesData _$TopDevicesDataFromJson(Map<String, dynamic> json) =>
    TopDevicesData(
      month: json['month'] as String?,
      devices: (json['devices'] as List<dynamic>?)
          ?.map((e) => TopDevice.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TopDevicesDataToJson(TopDevicesData instance) =>
    <String, dynamic>{
      'month': instance.month,
      'devices': instance.devices?.map((e) => e.toJson()).toList(),
    };

TopDevice _$TopDeviceFromJson(Map<String, dynamic> json) => TopDevice(
  name: json['name'] as String?,
  percentage: (json['percentage'] as num?)?.toDouble(),
);

Map<String, dynamic> _$TopDeviceToJson(TopDevice instance) => <String, dynamic>{
  'name': instance.name,
  'percentage': instance.percentage,
};
