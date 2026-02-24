import 'package:json_annotation/json_annotation.dart';

part 'reset_code_request_body.g.dart';

@JsonSerializable()
class ResetCodeRequestBody {
  final String resetCode;

  ResetCodeRequestBody({required this.resetCode});

  Map<String, dynamic> toJson() => _$ResetCodeRequestBodyToJson(this);
}
