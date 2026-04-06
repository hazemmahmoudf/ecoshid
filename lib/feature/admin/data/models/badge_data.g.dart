// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'badge_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BadgeData _$BadgeDataFromJson(Map<String, dynamic> json) => BadgeData(
  id: json['_id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  badgeIcon: json['badgeIcon'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  version: (json['__v'] as num).toInt(),
);

Map<String, dynamic> _$BadgeDataToJson(BadgeData instance) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'badgeIcon': instance.badgeIcon,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  '__v': instance.version,
};
