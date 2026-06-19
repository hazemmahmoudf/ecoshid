import 'package:json_annotation/json_annotation.dart';

part 'fcm_tokens_model.g.dart';

@JsonSerializable()
class FcmTokenModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? token;
  final String? platform;
  final DateTime? lastUsedAt;

  FcmTokenModel({this.id, this.token, this.platform, this.lastUsedAt});

  factory FcmTokenModel.fromJson(Map<String, dynamic> json) =>
      _$FcmTokenModelFromJson(json);

  Map<String, dynamic> toJson() => _$FcmTokenModelToJson(this);

  FcmTokenModel copyWith({
    String? id,
    String? token,
    String? platform,
    DateTime? lastUsedAt,
  }) {
    return FcmTokenModel(
      id: id ?? this.id,
      token: token ?? this.token,
      platform: platform ?? this.platform,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
    );
  }
}
