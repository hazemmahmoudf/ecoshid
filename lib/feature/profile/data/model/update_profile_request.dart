// ignore_for_file: non_constant_identifier_names

import 'package:json_annotation/json_annotation.dart';

part 'update_profile_request.g.dart';

@JsonSerializable(includeIfNull: false)
class UpdateProfileRequest {
  final String? name;         
  final String? username;
  final String? email;
  final String? address;      
  final String? gender;
  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;   
  final String? phone;

  UpdateProfileRequest({
    this.name,
    this.username,
    this.email,
    this.address,
    this.gender,
    this.dateOfBirth,
    this.phone,
  });

  Map<String, dynamic> toJson() => _$UpdateProfileRequestToJson(this);
}