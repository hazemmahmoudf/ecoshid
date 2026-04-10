// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analyze_reading_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnalyzeReadingModel _$AnalyzeReadingModelFromJson(Map<String, dynamic> json) =>
    AnalyzeReadingModel(
      id: (json['id'] as num?)?.toInt(),
      type: json['type'] as String?,
      severity: json['severity'] as String?,
      message: json['message'] as String?,
      value: json['value'] as num?,
      threshold: json['threshold'] as num?,
    );

Map<String, dynamic> _$AnalyzeReadingModelToJson(
  AnalyzeReadingModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'severity': instance.severity,
  'message': instance.message,
  'value': instance.value,
  'threshold': instance.threshold,
};
