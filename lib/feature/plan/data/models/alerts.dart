import 'package:json_annotation/json_annotation.dart';

part 'alerts.g.dart';

@JsonSerializable()
class Alerts {
  final bool exceedingLimit;
  final bool nearLimit;
  final bool completedEarly;

  Alerts({
    required this.exceedingLimit,
    required this.nearLimit,
    required this.completedEarly,
  });

  factory Alerts.fromJson(Map<String, dynamic> json) =>
      _$AlertsFromJson(json);

  Map<String, dynamic> toJson() => _$AlertsToJson(this);
}