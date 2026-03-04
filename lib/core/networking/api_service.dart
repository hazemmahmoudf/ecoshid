import 'package:dio/dio.dart';
import 'package:ecoshid/feature/devices/data/models/categories_response.dart';
import 'package:ecoshid/feature/devices/data/models/device_details_response.dart';
import 'package:ecoshid/feature/devices/data/models/devices_response.dart';
import 'package:ecoshid/feature/devices/data/models/locations_response.dart';
import 'package:ecoshid/feature/devices/data/models/update_device_request.dart';
import 'package:ecoshid/feature/devices/data/models/update_device_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../../feature/auth/data/model/auth_response.dart';
import '../../feature/auth/data/model/default_response.dart';
import '../../feature/auth/data/model/forget_password_request_body.dart';
import '../../feature/auth/data/model/forget_password_response.dart';
import '../../feature/auth/data/model/login_request_body.dart';
import '../../feature/auth/data/model/register_request_body.dart';
import '../../feature/auth/data/model/reset_code_request_body.dart';
import '../../feature/auth/data/model/reset_code_response.dart';
import '../../feature/auth/data/model/reset_password_request_body.dart';
import '../../feature/auth/data/model/reset_password_response.dart';
import '../../feature/devices/data/models/add_device_request.dart';
import '../../feature/devices/data/models/add_device_response.dart';
import '../../feature/devices/data/models/delete_device_response.dart';
import '../../feature/profile/data/model/change_password_request.dart';
import '../../feature/profile/data/model/change_password_response.dart';
import '../../feature/profile/data/model/profile_response.dart';
import '../../feature/profile/data/model/update_profile_request.dart';
import 'api_constants.dart';
part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  // ================= AUTH =================

  @POST(ApiConstants.login)
  Future<AuthResponse> login(@Body() LoginRequestBody loginRequestBody);

  @POST(ApiConstants.signup)
  Future<AuthResponse> signup(@Body() RegisterRequestBody registerRequestBody);

  @POST(ApiConstants.forgetPassword)
  Future<ForgetPasswordResponse> forgetPassword(
    @Body() ForgetPasswordRequestBody forgetPasswordRequestBody,
  );

  @POST(ApiConstants.resetCode)
  Future<ResetCodeResponse> resetCode(
    @Body() ResetCodeRequestBody resetCodeRequestBody,
  );
  @POST(ApiConstants.resetPassword)
  Future<ResetPasswordResponse> resetPassword(
    @Body() ResetPasswordRequestBody resetPasswordRequestBody,
  );

  // ================= PROFILE =================

  @GET(ApiConstants.profile)
  Future<ProfileResponse> getProfile();

  @PUT(ApiConstants.profile)
  Future<ProfileResponse> updateProfile(@Body() UpdateProfileRequest request);

  @PUT(ApiConstants.changePassword)
  Future<ChangePasswordResponse> changePassword(
    @Body() ChangePasswordRequest request,
  );

  // ================= GENERAL =================

  @DELETE(ApiConstants.profile)
  Future<DefaultResponse> deleteUser();

  @POST(ApiConstants.logout)
  Future<DefaultResponse> logout();

  //   ============== Devices ====================
  @GET(ApiConstants.getDevices)
  Future<DevicesResponse> getDevices();

  @GET(ApiConstants.getCategories)
  Future<CategoriesResponse> getCategories();

  @GET(ApiConstants.getLocation)
  Future<LocationsResponse> getLocations();

  @GET(ApiConstants.getDeviceById)
  Future<DeviceDetailsResponse> getDeviceDetails(@Path() String deviceId);

  @DELETE(ApiConstants.deleteDevice)
  Future<DeleteDeviceResponse> deleteDevice(@Path() String deviceId);

  @PUT(ApiConstants.updateDevice)
  Future<UpdateDeviceResponse> updateDevice(
    @Path() String deviceId,
    @Body() UpdateDeviceRequest newDevice,
  );

  @POST(ApiConstants.addDevice)
  Future<AddDeviceResponse> addDevice(@Body() AddDeviceRequest newDevice);
}
