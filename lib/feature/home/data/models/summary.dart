import 'package:json_annotation/json_annotation.dart';

part 'summary.g.dart';

@JsonSerializable()
class Summary {
  final int totalDevices;
  final int onlineDevices;
  final int offlineDevices;
  final String month;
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