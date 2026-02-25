import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/model/user_model.dart';

part 'edit_profile_state.freezed.dart';

@freezed
class EditProfileState with _$EditProfileState {
  const factory EditProfileState.initial({
    UserModel? user,

  }) = _Initial;

  const factory EditProfileState.loading() = _Loading;

  const factory EditProfileState.success({
    required UserModel user,
    String? message,

  }) = _Success;

  const factory EditProfileState.error({
    required String message,
    UserModel? user,

  }) = _Error;
}
