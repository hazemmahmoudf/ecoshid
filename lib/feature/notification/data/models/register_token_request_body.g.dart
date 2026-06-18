// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_token_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterTokenRequestBody _$RegisterTokenRequestBodyFromJson(
  Map<String, dynamic> json,
) => RegisterTokenRequestBody(
  token: json['token'] as String,
  platform: json['platform'] as String,
);

Map<String, dynamic> _$RegisterTokenRequestBodyToJson(
  RegisterTokenRequestBody instance,
) => <String, dynamic>{'token': instance.token, 'platform': instance.platform};
