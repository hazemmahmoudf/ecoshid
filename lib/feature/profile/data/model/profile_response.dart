import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';

part 'profile_response.g.dart';

@JsonSerializable()
class ProfileResponse {
  final String? status;
  final String? message;
  final UserModel? data;

  ProfileResponse({
    this.status,
    this.message,
    this.data,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);

  ProfileResponse copyWith({
    String? status,
    String? message,
    UserModel? data,
  }) {
    return ProfileResponse(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}
