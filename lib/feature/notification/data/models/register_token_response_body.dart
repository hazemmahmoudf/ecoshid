import 'package:json_annotation/json_annotation.dart';

part 'register_token_response_body.g.dart';

@JsonSerializable()
class RegisterTokenResponseBody {
  final String? status;
  final String? message;

  RegisterTokenResponseBody({this.status, this.message});

  factory RegisterTokenResponseBody.fromJson(Map<String, dynamic> json) =>
      _$RegisterTokenResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterTokenResponseBodyToJson(this);
}
