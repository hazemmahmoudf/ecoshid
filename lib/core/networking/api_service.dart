import 'package:dio/dio.dart';
import 'package:ecoshid/feature/devices/data/models/add_device_request.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import '../../feature/auth/data/model/auth_response.dart';
import '../../feature/auth/data/model/forget_password_request_body.dart';
import '../../feature/auth/data/model/forget_password_response.dart';
import '../../feature/auth/data/model/login_request_body.dart';
import '../../feature/auth/data/model/register_request_body.dart';
import '../../feature/auth/data/model/reset_code_request_body.dart';
import '../../feature/auth/data/model/reset_code_response.dart';
import '../../feature/auth/data/model/reset_password_request_body.dart';
import '../../feature/auth/data/model/reset_password_response.dart';
import '../../feature/devices/data/models/categories_request.dart';
import '../../feature/devices/data/models/delete_device_response.dart';
import '../../feature/devices/data/models/device_model.dart';
import '../../feature/devices/data/models/device_response.dart';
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
  @GET(ApiConstants.getDevices)
  Future<DevicesResponse> getDevices();

  @POST(ApiConstants.addDevice)
  Future<AddDeviceResponse> addDevice(@Body() AddDeviceRequest newDevice);
  @GET(ApiConstants.getCategories)
  Future<CategoriesRequest> getCategories();
  @DELETE(ApiConstants.deleteDevice)
  Future<DeleteDeviceResponse> deleteDevice(@Path() String deviceId);
  @PUT(ApiConstants.updateDevice)
  Future<AddDeviceResponse> updateDevice(
      @Path() String deviceId, @Body() AddDeviceRequest newDevice);
  @GET(ApiConstants.getDeviceById)
  Future<DeviceResponse>getDeviceById(@Path() String deviceId);
}
