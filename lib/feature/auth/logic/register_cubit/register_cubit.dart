// ignore_for_file: avoid_print
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/helper/fcm_token_helper.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/secure_storage_service.dart';
import '../../data/model/register_request_body.dart';
import '../../data/repos/register_repo.dart';
import '../../presentation/ui/widgets/gender_selector.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final formKey = GlobalKey<FormState>();

  // ---------- Controllers ----------
  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController dateOfBirthController =
      TextEditingController(); // for UI
  String dateOfBirthForApi = ""; // ISO format YYYY-MM-DD for API
  Gender selectedGender = Gender.male;
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  final RegisterRepo _registerRepo;
  RegisterCubit(this._registerRepo) : super(const RegisterState.initial());

  bool isTermsAccepted = false;

  void changeTerms(bool value) {
    isTermsAccepted = value;
  }

  void printScreenData() {
    print("👤 Name: ${nameController.text}");
    print("👤 Username: ${usernameController.text}");
    print("📧 Email: ${emailController.text}");
    print("📞 Phone: ${phoneController.text}");
    print("🎂 DOB (UI): ${dateOfBirthController.text}");
    print("🎂 DOB (API): $dateOfBirthForApi");
    print("⚧ Gender: ${selectedGender == Gender.male ? "male" : "female"}");
    print("🔑 Password: ${passwordController.text}");
  }

  /// Register API call
  Future<void> register() async {
    if (isClosed) return;

    emit(const RegisterState.loading());

    final request = RegisterRequestBody(
      name: nameController.text.trim(),
      username: usernameController.text.trim(),
      email: emailController.text.trim(),
      address: addressController.text.trim(),
      phone: phoneController.text.trim(),
      dateOfBirth: dateOfBirthForApi,
      gender: selectedGender == Gender.male ? "male" : "female",
      password: passwordController.text,
      confirmPassword: confirmPasswordController.text,
    );

    final result = await _registerRepo.register(request);

    if (isClosed) return;

    result.when(
      success: (authResponse) async {
        if (authResponse.token != null) {
          await SecureStorageService.instance.saveAccessToken(
            authResponse.token!,
          );
        }

        final role = authResponse.data?.role;
        if (role != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('role', role);
        }

        // Register FCM token (works whether permission granted or denied)
        await FcmTokenHelper.registerFcmToken();

        // Sync notification state with backend based on OS permission
        await FcmTokenHelper.syncNotificationStateWithBackend();

        emit(RegisterState.success(authResponse));
      },
      failure: (error) {
        emit(
          RegisterState.error(
            error.apiErrorModel.message ?? "please try again later",
          ),
        );
      },
    );
  }

  void resetState() {
    emit(const RegisterState.initial());
  }
}
