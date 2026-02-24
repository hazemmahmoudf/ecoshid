import 'package:freezed_annotation/freezed_annotation.dart';
part 'category_model.g.dart';

@JsonSerializable()

class CategoryModel {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String? createdAt;
  final String? updatedAt;
  CategoryModel({
    required this.id,
    required this.name,
     this.createdAt,
     this.updatedAt,
  });
  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

