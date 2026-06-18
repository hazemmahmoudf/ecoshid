import 'package:json_annotation/json_annotation.dart';

part 'register_token_request_body.g.dart';

@JsonSerializable()
class RegisterTokenRequestBody {
  final String token;
  final String platform;

  RegisterTokenRequestBody({required this.token, required this.platform});

  factory RegisterTokenRequestBody.fromJson(Map<String, dynamic> json) =>
      _$RegisterTokenRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterTokenRequestBodyToJson(this);
}
