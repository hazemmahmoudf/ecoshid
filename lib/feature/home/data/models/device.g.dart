// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Device _$DeviceFromJson(Map<String, dynamic> json) => Device(
  id: json['id'] as String,
  name: json['name'] as String,
  location: json['location'] as String,
  status: json['status'] as String,
  categoryId: json['categoryId'] as String,
  todayConsumption: (json['todayConsumption'] as num).toDouble(),
);

Map<String, dynamic> _$DeviceToJson(Device instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'location': instance.location,
  'status': instance.status,
  'categoryId': instance.categoryId,
  'todayConsumption': instance.todayConsumption,
};
