import 'package:json_annotation/json_annotation.dart';

import '../../../notification/data/models/fcm_tokens_model.dart';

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

  final bool? notificationEnabled;
final List<FcmTokenModel>?fcmTokens;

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
    this.notificationEnabled,
    this.fcmTokens,
  });

  factory User.fromJson(Map<String, dynamic> json) =>
      _$UserFromJson(json);
}