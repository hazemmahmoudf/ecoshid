// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fcm_tokens_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FcmTokenModel _$FcmTokenModelFromJson(Map<String, dynamic> json) =>
    FcmTokenModel(
      id: json['_id'] as String?,
      token: json['token'] as String?,
      platform: json['platform'] as String?,
      lastUsedAt: json['lastUsedAt'] == null
          ? null
          : DateTime.parse(json['lastUsedAt'] as String),
    );

Map<String, dynamic> _$FcmTokenModelToJson(FcmTokenModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'token': instance.token,
      'platform': instance.platform,
      'lastUsedAt': instance.lastUsedAt?.toIso8601String(),
    };
