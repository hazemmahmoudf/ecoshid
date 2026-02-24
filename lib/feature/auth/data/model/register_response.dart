import 'package:json_annotation/json_annotation.dart';
import 'user.dart';

part 'register_response.g.dart';

@JsonSerializable()
class RegisterResponse {
  final String? status;
  final String? message;
  final User? data;
  final String? token;

  RegisterResponse({this.status, this.message, this.data, this.token});

  factory RegisterResponse.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseFromJson(json);
}
