// ignore_for_file: non_constant_identifier_names

import 'package:json_annotation/json_annotation.dart';

import '../../../notification/data/models/fcm_tokens_model.dart';
import 'badge_model.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? name;
  final String? username;
  final String? email;
  final String? address;
  final String? gender;
  final String? phone;
  final String? role;

  final List<BadgeModel>? badges;

  @JsonKey(name: 'date_of_birth')
  final DateTime? dateOfBirth;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  @JsonKey(name: '__v')
  final int? v;

  final DateTime? passwordChangedAt;
  final bool? notificationEnabled;
  final List<FcmTokenModel>? fcmTokens;
  
  UserModel({
    this.id,
    this.name,
    this.username,
    this.email,
    this.address,
    this.gender,
    this.phone,
    this.role,
    this.badges,
    this.dateOfBirth,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.passwordChangedAt,
    this.notificationEnabled,
    this.fcmTokens,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({
    String? id,
    String? name,
    String? username,
    String? email,
    String? address,
    String? gender,
    String? phone,
    String? role,
    List<BadgeModel>? badges,
    DateTime? dateOfBirth,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
    DateTime? passwordChangedAt,
    bool? notificationEnabled,
    List<FcmTokenModel>? fcmTokens,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      address: address ?? this.address,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      badges: badges ?? this.badges,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      v: v ?? this.v,
      passwordChangedAt: passwordChangedAt ?? this.passwordChangedAt,
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
      fcmTokens: fcmTokens ?? this.fcmTokens,
    );
  }
}