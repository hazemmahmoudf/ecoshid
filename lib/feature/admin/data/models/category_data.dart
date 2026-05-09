import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'category_data.g.dart';

@JsonSerializable()
class CategoryData extends Equatable {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String categoryIcon;
  final String createdAt;
  final String updatedAt;

  @JsonKey(name: '__v')
  final int version;

  const CategoryData({
    required this.id,
    required this.name,
    required this.categoryIcon,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDataToJson(this);

  @override
  List<Object?> get props => [id];
}
