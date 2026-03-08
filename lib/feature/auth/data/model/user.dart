import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  final String? name;
  final String? username;
  final String? email;
  final String? address;
  final String? gender;

  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;

  final String? phone;
  final String? role;
  final List<dynamic>? badges;

  @JsonKey(name: '_id')
  final String? id;

  final String? createdAt;
  final String? updatedAt;

  @JsonKey(name: '__v')
  final int? v;

  User({
    this.name,
    this.username,
    this.email,
    this.address,
    this.gender,
    this.dateOfBirth,
    this.phone,
    this.role,
    this.badges,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory User.fromJson(Map<String, dynamic> json) =>
      _$UserFromJson(json);
}