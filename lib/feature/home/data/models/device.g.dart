// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Device _$DeviceFromJson(Map<String, dynamic> json) => Device(
  id: json['id'] as String? ?? '',
  name: json['name'] as String? ?? 'Unnamed Device',
  location: json['location'] == null
      ? null
      : Location.fromJson(json['location'] as Map<String, dynamic>),
  status: json['status'] as String? ?? 'OFF',
  category: json['categoryId'] == null
      ? null
      : Category.fromJson(json['categoryId'] as Map<String, dynamic>),
  todayConsumption: json['todayConsumption'] as num? ?? 0,
);

Map<String, dynamic> _$DeviceToJson(Device instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'location': instance.location?.toJson(),
  'status': instance.status,
  'categoryId': instance.category?.toJson(),
  'todayConsumption': instance.todayConsumption,
};

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
  id: json['_id'] as String? ?? '',
  name: json['name'] as String? ?? 'Unknown Location',
);

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
};

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
  id: json['_id'] as String? ?? '',
  name: json['name'] as String? ?? 'Unknown Category',
  categoryIcon: json['categoryIcon'] as String? ?? '',
);

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
  'categoryIcon': instance.categoryIcon,
};
