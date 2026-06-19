// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  name: json['name'] as String?,
  username: json['username'] as String?,
  email: json['email'] as String?,
  address: json['address'] as String?,
  gender: json['gender'] as String?,
  dateOfBirth: json['date_of_birth'] as String?,
  phone: json['phone'] as String?,
  role: json['role'] as String?,
  badges: json['badges'] as List<dynamic>?,
  id: json['_id'] as String?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  v: (json['__v'] as num?)?.toInt(),
  notificationEnabled: json['notificationEnabled'] as bool?,
  fcmTokens: (json['fcmTokens'] as List<dynamic>?)
      ?.map((e) => FcmTokenModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'name': instance.name,
  'username': instance.username,
  'email': instance.email,
  'address': instance.address,
  'gender': instance.gender,
  'date_of_birth': instance.dateOfBirth,
  'phone': instance.phone,
  'role': instance.role,
  'badges': instance.badges,
  '_id': instance.id,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  '__v': instance.v,
  'notificationEnabled': instance.notificationEnabled,
  'fcmTokens': instance.fcmTokens,
};
