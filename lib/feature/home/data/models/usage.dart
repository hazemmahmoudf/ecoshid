import 'package:json_annotation/json_annotation.dart';
part 'usage.g.dart';

@JsonSerializable()
class Usage {
  final double total;
  final double cost;

  Usage({
    required this.total,
    required this.cost,
  });

  factory Usage.fromJson(Map<String, dynamic> json) =>
      _$UsageFromJson(json);

  Map<String, dynamic> toJson() => _$UsageToJson(this);
}