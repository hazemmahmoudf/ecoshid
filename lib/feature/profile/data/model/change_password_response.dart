import 'package:json_annotation/json_annotation.dart';

part 'change_password_response.g.dart';

@JsonSerializable()
class ChangePasswordResponse {
  final String? status;
  final String? message;
  final List<ChangePasswordError>? errors; // جديد

  ChangePasswordResponse({
    this.status,
    this.message,
    this.errors,
  });

  factory ChangePasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordResponseFromJson(json);
}

@JsonSerializable()
class ChangePasswordError {
  final String? type;
  final String? value;
  final String? msg;
  final String? path;
  final String? location;

  ChangePasswordError({
    this.type,
    this.value,
    this.msg,
    this.path,
    this.location,
  });

  factory ChangePasswordError.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordErrorFromJson(json);
}