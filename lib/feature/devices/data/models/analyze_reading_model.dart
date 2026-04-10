import 'package:freezed_annotation/freezed_annotation.dart';

part 'analyze_reading_model.g.dart';

@JsonSerializable()
class AnalyzeReadingModel {
  final int? id;
  final String? type;
  final String? severity;
  final String? message;
  final num? value;
  final num? threshold;

  AnalyzeReadingModel({
    this.id,
    this.type,
    this.severity,
    this.message,
    this.value,
    this.threshold,
  });

  factory AnalyzeReadingModel.fromJson(Map<String, dynamic> json) =>
      _$AnalyzeReadingModelFromJson(json);

  Map<String, dynamic> toJson() => _$AnalyzeReadingModelToJson(this);
}
