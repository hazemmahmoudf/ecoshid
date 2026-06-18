import 'package:dio/dio.dart';
import 'package:ecoshid/feature/plan/data/models/edit_plan_request_body.dart';
import 'package:ecoshid/feature/plan/data/models/plan_request_body.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import '../../feature/admin/data/models/add_badge_response_body.dart';
import '../../feature/admin/data/models/add_category_response_body.dart';
import '../../feature/admin/data/models/add_location_response_body.dart';
import '../../feature/admin/data/models/badge_details_response_body.dart';
import '../../feature/admin/data/models/badges_response_body.dart';
import '../../feature/admin/data/models/categories_response_body.dart';
import '../../feature/admin/data/models/category_details_response_body.dart';
import '../../feature/admin/data/models/location_details_response_body.dart';
import '../../feature/admin/data/models/locations_response_body.dart';
import '../../feature/admin/data/models/update_badge_response_body.dart';
import '../../feature/admin/data/models/update_category_response_body.dart';
import '../../feature/admin/data/models/update_location_response_body.dart';
import '../../feature/all_devices/data/models/devices_response.dart';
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
import '../../feature/device_details/data/models/delete_device_response.dart';
import '../../feature/device_details/data/models/device_health_response.dart';
import '../../feature/device_form/data/models/add_device_request.dart';
import '../../feature/device_form/data/models/add_device_response.dart';
import '../../feature/device_form/data/models/update_device_request.dart';
import '../../feature/device_form/data/models/update_device_response.dart';
import '../../feature/home/data/models/dashboard_response.dart';
import '../../feature/notification/data/models/mark_read_response_body.dart';
import '../../feature/notification/data/models/notifications_response_body.dart';
import '../../feature/notification/data/models/register_token_request_body.dart';
import '../../feature/notification/data/models/register_token_response_body.dart';
import '../../feature/notification/data/models/toggle_notifications_response.dart';
import '../../feature/plan/data/models/all_plans_response.dart';
import '../../feature/plan/data/models/current_plan_response.dart';
import '../../feature/plan/data/models/plan_response.dart';
import '../../feature/profile/data/model/change_password_request.dart';
import '../../feature/profile/data/model/change_password_response.dart';
import '../../feature/profile/data/model/profile_response.dart';
import '../../feature/profile/data/model/update_profile_request.dart';
import '../../feature/reports/data/models/month_usage_response.dart';
import '../../feature/reports/data/models/monthly_consumption_response.dart';
import '../../feature/reports/data/models/top_devices_response.dart';
import '../../feature/reports/data/models/weekly_consumption_response.dart';
import '../../feature/reports/data/models/yearly_consumption_response.dart';
import '../shared/models/device_status_response.dart';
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
  Future<ForgetPasswordResponse> forgetPassword(@Body() ForgetPasswordRequestBody forgetPasswordRequestBody);

  @POST(ApiConstants.resetCode)
  Future<ResetCodeResponse> resetCode(@Body() ResetCodeRequestBody resetCodeRequestBody);
  @POST(ApiConstants.resetPassword)
  Future<ResetPasswordResponse> resetPassword(@Body() ResetPasswordRequestBody resetPasswordRequestBody);

  // ================= PROFILE =================

  @GET(ApiConstants.profile)
  Future<ProfileResponse> getProfile();

  @PUT(ApiConstants.profile)
  Future<ProfileResponse> updateProfile(@Body() UpdateProfileRequest request);

  @PUT(ApiConstants.changePassword)
  Future<ChangePasswordResponse> changePassword(@Body() ChangePasswordRequest request);

  // ================= GENERAL =================

  @DELETE(ApiConstants.profile)
  Future<DefaultResponse> deleteUser();

  @POST(ApiConstants.logout)
  Future<DefaultResponse> logout();

  // ================= DEVICES =================

  @GET(ApiConstants.getDevices)
  Future<DevicesResponse> getDevices();

  @DELETE(ApiConstants.deleteDevice)
  Future<DeleteDeviceResponse> deleteDevice(@Path() String deviceId);

  @PUT(ApiConstants.updateDevice)
  Future<UpdateDeviceResponse> updateDevice(@Path() String deviceId, @Body() UpdateDeviceRequest newDevice);

  @POST(ApiConstants.addDevice)
  Future<AddDeviceResponse> addDevice(@Body() AddDeviceRequest newDevice);

  @GET(ApiConstants.getDeviceHealth)
  Future<DeviceHealthResponse> getDeviceHealth(@Path() String deviceId);
  @PUT(ApiConstants.updateDeviceStatus)
  Future<DeviceStatusResponse> updateDeviceStatus(@Path() String deviceId, @Body() Map<String, dynamic> body);

  // ================= CATEGORIES =================

  @POST(ApiConstants.addCategory)
  @MultiPart()
  Future<AddCategoryResponseBody> addCategory(@Body() FormData formData);

  @GET(ApiConstants.getCategories)
  Future<CategoriesResponseBody> getCategories();

  @GET(ApiConstants.getCategory)
  Future<CategoryDetailsResponseBody> getCategory(@Path('id') String id);

  @DELETE(ApiConstants.deleteCategory)
  Future<DefaultResponse> deleteCategory(@Path('id') String id);

  @PUT(ApiConstants.putCategory)
  @MultiPart()
  Future<UpdateCategoryResponseBody> updateCategory(@Path('id') String id, @Body() FormData formData);

  // ================= BADGES =================

  @POST(ApiConstants.addBadges)
  @MultiPart()
  Future<AddBadgeResponseBody> addBadge(@Body() FormData formData);

  @GET(ApiConstants.getBadges)
  Future<BadgesResponseBody> getBadges();

  @GET(ApiConstants.getBadge)
  Future<BadgeDetailsResponseBody> getBadge(@Path('id') String id);

  @DELETE(ApiConstants.deleteBadge)
  Future<DefaultResponse> deleteBadge(@Path('id') String id);

  @PUT(ApiConstants.putBadge)
  @MultiPart()
  Future<UpdateBadgeResponseBody> updateBadge(@Path('id') String id, @Body() FormData formData);

  // ================= LOCATIONS =================

  @POST(ApiConstants.addLocation)
  Future<AddLocationResponseBody> addLocation(@Body() Map<String, dynamic> body);

  @GET(ApiConstants.getLocations)
  Future<LocationsResponseBody> getLocations();

  @GET(ApiConstants.getLocation)
  Future<LocationDetailsResponseBody> getLocation(@Path('id') String id);

  @DELETE(ApiConstants.deleteLocation)
  Future<DefaultResponse> deleteLocation(@Path('id') String id);

  @PUT(ApiConstants.putLocation)
  Future<UpdateLocationResponseBody> updateLocation(@Path('id') String id, @Body() Map<String, dynamic> body);

  // ================= DASHBOARD =================
  @GET(ApiConstants.getDashboard)
  Future<DashboardResponse> getDashboard();

  // ================= PLAN =================
  @GET(ApiConstants.getCurrentPlan)
  Future<CurrentPlanResponse> getCurrentPlan();

  @GET(ApiConstants.getPlans)
  Future<AllPlansResponse> getPlans();

  @POST(ApiConstants.addPlan)
  Future<PlanResponse> addPlan(@Body() PlanRequestBody body);

  @PUT(ApiConstants.putPlan)
  Future<PlanResponse> updatePlan(@Path('id') String id, @Body() EditPlanRequestBody body);
  @GET(ApiConstants.getPlan)
  Future<PlanResponse> getPlan(@Path('id') String id);

  @DELETE(ApiConstants.deletePlan)
  Future<DefaultResponse> deletePlan(@Path('id') String id);

  // reports
  @GET(ApiConstants.monthUsage)
  Future<MonthUsageResponse> getMonthUsage(@Query('year') int year, @Query('month') int month);

  @GET(ApiConstants.weeklyConsumption)
  Future<WeeklyConsumptionResponse> getWeeklyConsumption(@Query('year') int year, @Query('month') int month);

  @GET(ApiConstants.monthlyConsumption)
  Future<MonthlyConsumptionResponse> getMonthlyConsumption(@Query('year') int year);

  @GET(ApiConstants.yearConsumption)
  Future<YearlyConsumptionResponse> getYearConsumption(@Query('year') int year);

  @GET(ApiConstants.topDevices)
  Future<TopDevicesResponse> getTopDevices(@Query('year') int year, @Query('month') int month);

  
  // ================= NOTIFICATIONS =================

  @POST(ApiConstants.registerToken)
  Future<RegisterTokenResponseBody> registerToken(
    @Body() RegisterTokenRequestBody requestBody,
  );

  @GET(ApiConstants.myNotifications)
  Future<NotificationsResponseBody> getMyNotifications();

  @PUT(ApiConstants.markAsRead)
  Future<MarkReadResponseBody> markNotificationAsRead(
    @Path("id") String notificationId,
  );

  @PUT(ApiConstants.toggleNotifications)
  Future<ToggleNotificationsResponse> toggleNotifications();

}
