// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangePasswordResponse _$ChangePasswordResponseFromJson(
  Map<String, dynamic> json,
) => ChangePasswordResponse(
  status: json['status'] as String?,
  message: json['message'] as String?,
  errors: (json['errors'] as List<dynamic>?)
      ?.map((e) => ChangePasswordError.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ChangePasswordResponseToJson(
  ChangePasswordResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'errors': instance.errors,
};

ChangePasswordError _$ChangePasswordErrorFromJson(Map<String, dynamic> json) =>
    ChangePasswordError(
      type: json['type'] as String?,
      value: json['value'] as String?,
      msg: json['msg'] as String?,
      path: json['path'] as String?,
      location: json['location'] as String?,
    );

Map<String, dynamic> _$ChangePasswordErrorToJson(
  ChangePasswordError instance,
) => <String, dynamic>{
  'type': instance.type,
  'value': instance.value,
  'msg': instance.msg,
  'path': instance.path,
  'location': instance.location,
};
