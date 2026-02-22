import 'package:json_annotation/json_annotation.dart';

part 'register_request_body.g.dart';

@JsonSerializable()
class RegisterRequestBody {
  final String name;
  final String username;
  final String email;
  final String address;
  final String gender;

  @JsonKey(name: 'date_of_birth')
  final String dateOfBirth;

  final String phone;
  final String password;
  final String confirmPassword;

  RegisterRequestBody({
    required this.name,
    required this.username,
    required this.email,
    required this.address,
    required this.gender,
    required this.dateOfBirth,
    required this.phone,
    required this.password,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() => _$RegisterRequestBodyToJson(this);
}