import 'package:json_annotation/json_annotation.dart';
import 'user.dart';

part 'auth_response.g.dart';

@JsonSerializable()
class AuthResponse {
  final String? status;
  final String? message;
  final User? data;
  final String? token;


  AuthResponse({
    this.status,
    this.message,
    this.data,
    this.token,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);

  AuthResponse copyWith({
    String? status,
    String? message,
    User? data,
    String? token,
  }) {
    return AuthResponse(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
      token: token ?? this.token,
    );
  }
}
