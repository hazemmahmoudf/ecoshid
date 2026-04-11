import 'package:json_annotation/json_annotation.dart';

part 'usage.g.dart';

@JsonSerializable()
class Usage {
  @JsonKey(defaultValue: 0)
  final num total;
  @JsonKey(defaultValue: 0)
  final num cost;

  Usage({
    required this.total,
    required this.cost,
  });

  factory Usage.fromJson(Map<String, dynamic> json) =>
      _$UsageFromJson(json);

  Map<String, dynamic> toJson() => _$UsageToJson(this);
}
