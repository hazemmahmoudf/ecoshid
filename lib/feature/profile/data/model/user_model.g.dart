// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['_id'] as String?,
  name: json['name'] as String?,
  username: json['username'] as String?,
  email: json['email'] as String?,
  address: json['address'] as String?,
  gender: json['gender'] as String?,
  phone: json['phone'] as String?,
  role: json['role'] as String?,
  badges: (json['badges'] as List<dynamic>?)
      ?.map((e) => BadgeModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  dateOfBirth: json['date_of_birth'] == null
      ? null
      : DateTime.parse(json['date_of_birth'] as String),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  v: (json['__v'] as num?)?.toInt(),
  passwordChangedAt: json['passwordChangedAt'] == null
      ? null
      : DateTime.parse(json['passwordChangedAt'] as String),
  notificationEnabled: json['notificationEnabled'] as bool?,
  fcmTokens: (json['fcmTokens'] as List<dynamic>?)
      ?.map((e) => FcmTokenModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
  'username': instance.username,
  'email': instance.email,
  'address': instance.address,
  'gender': instance.gender,
  'phone': instance.phone,
  'role': instance.role,
  'badges': instance.badges,
  'date_of_birth': instance.dateOfBirth?.toIso8601String(),
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  '__v': instance.v,
  'passwordChangedAt': instance.passwordChangedAt?.toIso8601String(),
  'notificationEnabled': instance.notificationEnabled,
  'fcmTokens': instance.fcmTokens,
};
