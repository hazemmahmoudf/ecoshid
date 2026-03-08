import 'package:json_annotation/json_annotation.dart';

part 'reset_code_response.g.dart';

@JsonSerializable()
class ResetCodeResponse {
  final String? status;
  final String? message;

  ResetCodeResponse({this.status, this.message});

  factory ResetCodeResponse.fromJson(Map<String, dynamic> json) =>
      _$ResetCodeResponseFromJson(json);
}
