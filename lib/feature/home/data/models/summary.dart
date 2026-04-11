import 'package:json_annotation/json_annotation.dart';

part 'summary.g.dart';

@JsonSerializable()
class Summary {
  @JsonKey(defaultValue: 0)
  final int totalDevices;
  @JsonKey(defaultValue: 0)
  final int onlineDevices;
  @JsonKey(defaultValue: 0)
  final int offlineDevices;
  @JsonKey(defaultValue: '')
  final String month;
  @JsonKey(defaultValue: 0)
  final int today;

  Summary({
    required this.totalDevices,
    required this.onlineDevices,
    required this.offlineDevices,
    required this.month,
    required this.today,
  });

  factory Summary.fromJson(Map<String, dynamic> json) =>
      _$SummaryFromJson(json);

  Map<String, dynamic> toJson() => _$SummaryToJson(this);
}
