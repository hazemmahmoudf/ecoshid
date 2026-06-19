import 'package:dio/dio.dart';
import 'package:ecoshid/core/networking/api_service.dart';
import 'package:ecoshid/core/networking/dio_factory.dart';
import 'package:ecoshid/feature/admin/data/repos/badge_repo.dart';
import 'package:ecoshid/feature/admin/data/repos/category_repo.dart';
import 'package:ecoshid/feature/admin/data/repos/location_repo.dart';
import 'package:ecoshid/feature/all_devices/data/repos/all_devices_repo.dart';
import 'package:ecoshid/feature/device_details/logic/delete_device/delete_device_cubit.dart';
import 'package:get_it/get_it.dart';

import '../../feature/admin/logic/add_badge_cubit/add_badge_cubit.dart';
import '../../feature/admin/logic/add_category_cubit/add_category_cubit.dart';
import '../../feature/admin/logic/add_location_cubit/add_location_cubit.dart';
import '../../feature/admin/logic/badges_cubit/badges_cubit.dart';
import '../../feature/admin/logic/categories_cubit/categories_cubit.dart';
import '../../feature/admin/logic/delete_badge_cubit/delete_badge_cubit.dart';
import '../../feature/admin/logic/delete_category_cubit/delete_category_cubit.dart';
import '../../feature/admin/logic/delete_location_cubit/delete_location_cubit.dart';
import '../../feature/admin/logic/get_badge_cubit/get_badge_cubit.dart';
import '../../feature/admin/logic/get_category_cubit/get_category_cubit.dart';
import '../../feature/admin/logic/get_location_cubit/get_location_cubit.dart';
import '../../feature/admin/logic/locations_cubit/locations_cubit.dart';
import '../../feature/admin/logic/update_badge_cubit/update_badge_cubit.dart';
import '../../feature/admin/logic/update_category_cubit/update_category_cubit.dart';
import '../../feature/admin/logic/update_location_cubit/update_location_cubit.dart';
import '../../feature/all_devices/logic/all_devices/all_devices_cubit.dart';
import '../../feature/auth/data/repos/auth_repo.dart';
import '../../feature/auth/data/repos/forget_password_repo.dart';
import '../../feature/auth/data/repos/register_repo.dart';
import '../../feature/auth/data/repos/reset_code_repo.dart';
import '../../feature/auth/data/repos/reset_password_repo.dart';
import '../../feature/auth/logic/forget_password_cubit/forget_password_cubit.dart';
import '../../feature/auth/logic/login_cubit/auth_cubit.dart';
import '../../feature/auth/logic/register_cubit/register_cubit.dart';
import '../../feature/auth/logic/reset_code_cubit/reset_code_cubit.dart';
import '../../feature/auth/logic/reset_password_cubit/reset_password_cubit.dart';
import '../../feature/device_details/data/repos/device_details_repo.dart';
import '../../feature/device_details/logic/device_details/device_details_cubit.dart';
import '../../feature/device_details/logic/update_status/update_status_cubit.dart';
import '../../feature/device_form/data/repos/device_form_repo.dart';
import '../../feature/device_form/logic/device_form/device_form_cubit.dart';
import '../../feature/home/data/repos/home_repo.dart';
import '../../feature/home/logic/home/home_cubit.dart';
import '../../feature/notification/data/repos/notification_repo.dart';
import '../../feature/notification/logic/notification_cubit.dart';
import '../../feature/plan/data/repos/plan_repo.dart';
import '../../feature/plan/logic/add_plan/add_plan_cubit.dart';
import '../../feature/plan/logic/edit_plan/edit_plan_cubit.dart';
import '../../feature/plan/logic/plan/plan_cubit.dart';
import '../../feature/profile/data/repos/profile_repo.dart';
import '../../feature/profile/logic/change_password_cubit/change_password_cubit.dart';
import '../../feature/profile/logic/profile_cubit/profile_cubit.dart';
import '../../feature/profile/logic/update_profile_cubit/edit_profile_cubit.dart';
import '../../feature/reports/data/repos/reports_repo.dart';
import '../../feature/reports/logic/month_usage/month_usage_cubit.dart';
import '../../feature/reports/logic/monthly_consumption/monthly_consumption_cubit.dart';
import '../../feature/reports/logic/top_device/top_device_cubit.dart';
import '../../feature/reports/logic/weekly_consumption/weekly_consumption_cubit.dart';
import '../../feature/reports/logic/yearly_consumption/yearly_consumption_cubit.dart';
import '../../feature/reports/presentation/cubit/reports_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  final dio = DioFactory.getDio();
  getIt.registerLazySingleton<Dio>(() => dio);
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt()));

  getIt.registerLazySingleton<AuthRepo>(() => AuthRepo(getIt()));

  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt()));

  getIt.registerLazySingleton<RegisterRepo>(() => RegisterRepo(getIt()));
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit(getIt()));

  getIt.registerLazySingleton<ForgetPasswordRepo>(
    () => ForgetPasswordRepo(getIt()),
  );
  getIt.registerFactory<ForgetPasswordCubit>(
    () => ForgetPasswordCubit(getIt()),
  );
  getIt.registerLazySingleton<ResetCodeRepo>(() => ResetCodeRepo(getIt()));
  getIt.registerFactory<ResetCodeCubit>(() => ResetCodeCubit(getIt()));

  getIt.registerLazySingleton<ResetPasswordRepo>(
    () => ResetPasswordRepo(getIt()),
  );
  getIt.registerFactory<ResetPasswordCubit>(() => ResetPasswordCubit(getIt()));

  getIt.registerFactory<ReportsCubit>(() => ReportsCubit());

  getIt.registerLazySingleton<HomeRepo>(() => HomeRepo(getIt()));
  getIt.registerFactory<HomeCubit>(() => HomeCubit(getIt()));

  getIt.registerLazySingleton<PlanRepo>(() => PlanRepo(getIt()));
  getIt.registerFactory<PlanCubit>(() => PlanCubit(getIt()));
  getIt.registerFactory<AddPlanCubit>(() => AddPlanCubit(getIt()));
  
  getIt.registerFactoryParam<EditPlanCubit, String, void>(
    (planId, _) => EditPlanCubit(getIt(), planId: planId),
  );

  getIt.registerLazySingleton<ProfileRepo>(() => ProfileRepo(getIt()));
  getIt.registerFactory<ProfileCubit>(() => ProfileCubit(getIt()));
  getIt.registerFactory<EditProfileCubit>(() => EditProfileCubit(getIt()));
  getIt.registerFactory<ChangePasswordCubit>(
    () => ChangePasswordCubit(getIt()),
  );

  // ADMIN MODULES
  getIt.registerLazySingleton<CategoryRepo>(() => CategoryRepo(getIt()));
  getIt.registerFactory<AddCategoryCubit>(() => AddCategoryCubit(getIt()));
  getIt.registerFactory<CategoriesCubit>(() => CategoriesCubit(getIt()));
  getIt.registerFactory<GetCategoryCubit>(() => GetCategoryCubit(getIt()));
  getIt.registerFactory<DeleteCategoryCubit>(() => DeleteCategoryCubit(getIt()));
  getIt.registerFactory<UpdateCategoryCubit>(() => UpdateCategoryCubit(getIt()));

  getIt.registerLazySingleton<BadgeRepo>(() => BadgeRepo(getIt()));
  getIt.registerFactory<AddBadgeCubit>(() => AddBadgeCubit(getIt()));
  getIt.registerFactory<BadgesCubit>(() => BadgesCubit(getIt()));
  getIt.registerFactory<GetBadgeCubit>(() => GetBadgeCubit(getIt()));
  getIt.registerFactory<DeleteBadgeCubit>(() => DeleteBadgeCubit(getIt()));
  getIt.registerFactory<UpdateBadgeCubit>(() => UpdateBadgeCubit(getIt()));

  getIt.registerLazySingleton<LocationRepo>(() => LocationRepo(getIt()));
  getIt.registerFactory<AddLocationCubit>(() => AddLocationCubit(getIt()));
  getIt.registerFactory<LocationsCubit>(() => LocationsCubit(getIt()));
  getIt.registerFactory<GetLocationCubit>(() => GetLocationCubit(getIt()));
  getIt.registerFactory<DeleteLocationCubit>(() => DeleteLocationCubit(getIt()));
  getIt.registerFactory<UpdateLocationCubit>(() => UpdateLocationCubit(getIt()));

  getIt.registerFactory<AllDevicesCubit>(() => AllDevicesCubit(getIt()));
  getIt.registerFactory<DeleteDeviceCubit>(() => DeleteDeviceCubit(getIt()));
  getIt.registerFactory<DeviceDetailsCubit>(() => DeviceDetailsCubit(getIt()));
  getIt.registerFactory<DeviceFormCubit>(() => DeviceFormCubit(getIt()));
  getIt.registerFactory<UpdateStatusCubit>(() => UpdateStatusCubit(getIt()));

  getIt.registerLazySingleton<AllDevicesRepo>(() => AllDevicesRepo(getIt()));
  getIt.registerLazySingleton<DeviceFormRepo>(()=> DeviceFormRepo(getIt()));
  getIt.registerLazySingleton<DeviceDetailsRepo>(()=> DeviceDetailsRepo(getIt()));

//   reports
  getIt.registerLazySingleton<ReportsRepo>(() => ReportsRepo(getIt()));
  getIt.registerFactory<MonthUsageCubit>(() => MonthUsageCubit(getIt()));
  getIt.registerFactory<TopDeviceCubit>(() => TopDeviceCubit(getIt()));
  getIt.registerFactory<WeeklyConsumptionCubit>(() => WeeklyConsumptionCubit(getIt()));
  getIt.registerFactory<MonthlyConsumptionCubit>(() => MonthlyConsumptionCubit(getIt()));
  getIt.registerFactory<YearlyConsumptionCubit>(() => YearlyConsumptionCubit(getIt()));

  // Notifications
  getIt.registerLazySingleton<NotificationRepo>(
    () => NotificationRepo(getIt()),
  );
  getIt.registerFactory<NotificationCubit>(() => NotificationCubit(getIt()));


}
