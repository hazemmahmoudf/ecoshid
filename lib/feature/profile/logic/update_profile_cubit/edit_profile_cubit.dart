import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/constants/pref_keys.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/model/update_profile_request.dart';
import '../../data/model/user_model.dart';
import '../../data/repos/profile_repo.dart';
import 'edit_profile_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  final ProfileRepo _profileRepo;

  EditProfileCubit(this._profileRepo) : super(const EditProfileState.initial());

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final dobController = TextEditingController();
  final addressController = TextEditingController();

  String dobForApi = "";

// -------- LOAD FROM CACHE --------
Future<void> loadFromCache() async {
  final prefs = await SharedPreferences.getInstance();
  final cachedUsername = prefs.getString(PrefKeys.username);
  if (cachedUsername == null) return;

  final cachedDate = prefs.getString(PrefKeys.dateOfBirth);

  DateTime? parsedDate;
  if (cachedDate != null && cachedDate.isNotEmpty) {
    parsedDate = DateTime.tryParse(cachedDate);
  }

  final user = UserModel(
    username: cachedUsername,
    name: prefs.getString(PrefKeys.name),
    email: prefs.getString(PrefKeys.email),
    phone: prefs.getString(PrefKeys.phone),
    address: prefs.getString(PrefKeys.address),
    dateOfBirth: parsedDate,
  );

  // Controllers
  nameController.text = user.name ?? '';
  usernameController.text = user.username ?? '';
  phoneController.text = user.phone ?? '';
  emailController.text = user.email ?? '';
  addressController.text = user.address ?? '';

  dobController.text = user.dateOfBirth != null
      ? "${user.dateOfBirth!.year}-"
        "${user.dateOfBirth!.month.toString().padLeft(2, '0')}-"
        "${user.dateOfBirth!.day.toString().padLeft(2, '0')}"
      : '';

  dobForApi = dobController.text;

  emit(EditProfileState.initial(user: user));
}
 // -------- UPDATE PROFILE --------
Future<void> updateProfile() async {
  if (!formKey.currentState!.validate()) return;

  emit(const EditProfileState.loading());

  final request = UpdateProfileRequest(
    name: nameController.text,
    username: usernameController.text,
    email: emailController.text,
    phone: phoneController.text,
    dateOfBirth: dobForApi.isNotEmpty ? dobForApi : null,
    address: addressController.text,
  );

  final result = await _profileRepo.updateProfile(request);

  result.when(
    success: (_) async {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(PrefKeys.username, usernameController.text);
      await prefs.setString(PrefKeys.name, nameController.text);
      await prefs.setString(PrefKeys.email, emailController.text);
      await prefs.setString(PrefKeys.phone, phoneController.text);
      await prefs.setString(PrefKeys.address, addressController.text);
      await prefs.setString(PrefKeys.dateOfBirth, dobForApi);

      // 👇 دي أهم خطوة — نعمل reload من الكاش
      await loadFromCache();

      final updatedUser = UserModel(
        username: usernameController.text,
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        address: addressController.text,
        dateOfBirth:
            dobForApi.isNotEmpty ? DateTime.parse(dobForApi) : null,
      );

      emit(
        EditProfileState.success(
          user: updatedUser,
          message: 'Profile updated successfully',
        ),
      );
    },
    failure: (error) {
      final failedUser = UserModel(
        username: usernameController.text,
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        address: addressController.text,
        dateOfBirth:
            dobForApi.isNotEmpty ? DateTime.parse(dobForApi) : null,
      );

      emit(
        EditProfileState.error(
          user: failedUser,
          message:
              error.apiErrorModel.message ?? 'Failed to update profile',
        ),
      );
    },
  );
}
  void pickDate(DateTime picked) {
    dobController.text =
        "${picked.year}-${picked.month.toString().padLeft(2, '0')}-"
        "${picked.day.toString().padLeft(2, '0')}";
    dobForApi = dobController.text;
    emit(state);
  }

  @override
  Future<void> close() {
    nameController.dispose();
    usernameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    dobController.dispose();
    addressController.dispose();
    return super.close();
  }

  void resetState() {
    emit(const EditProfileState.initial());
  }
}
