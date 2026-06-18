import 'package:json_annotation/json_annotation.dart';

part 'mark_read_response_body.g.dart';

@JsonSerializable()
class MarkReadResponseBody {
  final String? status;
  final String? message;

  MarkReadResponseBody({this.status, this.message});

  factory MarkReadResponseBody.fromJson(Map<String, dynamic> json) =>
      _$MarkReadResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$MarkReadResponseBodyToJson(this);
}
