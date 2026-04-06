import 'package:json_annotation/json_annotation.dart';

part 'reset_password_request_body.g.dart';

@JsonSerializable()
class ResetPasswordRequestBody {
  final String email;
  final String password;

  ResetPasswordRequestBody({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() =>
      _$ResetPasswordRequestBodyToJson(this);
}
