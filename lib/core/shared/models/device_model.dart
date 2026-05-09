import 'package:ecoshid/core/shared/models/threshold_model.dart';
import 'package:ecoshid/feature/admin/data/models/category_data.dart';
import 'package:ecoshid/feature/admin/data/models/location_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'last_reading_model.dart';

part 'device_model.freezed.dart';
part 'device_model.g.dart';

@freezed
abstract class DeviceModel with _$DeviceModel {
  const factory DeviceModel({
    @JsonKey(name: '_id', defaultValue: '')
    required String id,

    @JsonKey(defaultValue: '')
    required String deviceId,

    @JsonKey(defaultValue: '')
    required String name,

    @JsonKey(defaultValue: '')
    required String description,

    @JsonKey(defaultValue: 'OFF')
    required String status,

    @JsonKey(defaultValue: false)
    required bool isOnline,

    @JsonKey(defaultValue: '')
    required String userId,

    @JsonKey(defaultValue: '')
    required String createdAt,

    @JsonKey(defaultValue: '')
    required String updatedAt,


    // -------- nested --------

    @JsonKey(fromJson: _locationFromJson)
    required LocationData location,

    @JsonKey(name: 'categoryId', fromJson: _categoryFromJson)
    required CategoryData category,

    @JsonKey(name: 'lastReading', fromJson: _lastReadingFromJson)
    LastReadingModel? lastReading,

    @JsonKey(fromJson: _thresholdFromJson)
    ThresholdsModel? thresholds,
  }) = _DeviceModel;

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);
}
CategoryData _categoryFromJson(dynamic json) {
  if (json is Map<String, dynamic>) {
    return CategoryData(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      categoryIcon: (json['categoryIcon'] ?? '').toString(),
      createdAt: '',
      updatedAt: '',
      version: 0,
    );
  }

  return CategoryData(
    id: '',
    name: 'Unknown',
    categoryIcon: '',
    createdAt: '',
    updatedAt: '',
    version: 0,
  );
}

LocationData _locationFromJson(dynamic json) {
  if (json is Map<String, dynamic>) {
    return LocationData(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      createdAt: '',
      updatedAt: '',
      version: 0,
    );
  }

  return LocationData(
    id: '',
    name: 'No Location',
    createdAt: '',
    updatedAt: '',
    version: 0,
  );
}

LastReadingModel? _lastReadingFromJson(dynamic json) {
  if (json is Map<String, dynamic>) {
    return LastReadingModel.fromJson(json);
  }
  return null;
}

ThresholdsModel? _thresholdFromJson(dynamic json) {
  if (json is Map<String, dynamic>) {
    return ThresholdsModel.fromJson(json);
  }
  return null;
}