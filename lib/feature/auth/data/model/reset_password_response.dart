import 'package:json_annotation/json_annotation.dart';
import 'user.dart';

part 'reset_password_response.g.dart';

@JsonSerializable()
class ResetPasswordResponse {
  final String? status;
  final String? message;
  final User? data;

  ResetPasswordResponse({
    this.status,
    this.message,
    this.data,
  });

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordResponseFromJson(json);
}
