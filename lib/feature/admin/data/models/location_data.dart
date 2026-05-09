import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'location_data.g.dart';

@JsonSerializable()
class LocationData extends Equatable {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String createdAt;
  final String updatedAt;

  @JsonKey(name: '__v')
  final int version;

  const LocationData({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory LocationData.fromJson(Map<String, dynamic> json) =>
      _$LocationDataFromJson(json);

  Map<String, dynamic> toJson() => _$LocationDataToJson(this);

  @override
  List<Object?> get props => [id]; // المقارنة بالـ id فقط
}
