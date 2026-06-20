import 'package:json_annotation/json_annotation.dart';

part 'pagination_model.g.dart';

@JsonSerializable()
class PaginationModel {
  final int? current;
  final int? limit;
  final int? total;
  final int? pages;

  PaginationModel({
    this.current,
    this.limit,
    this.total,
    this.pages,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationModelFromJson(json);
}