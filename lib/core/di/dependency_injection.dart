import 'package:dio/dio.dart';
import 'package:ecoshid/core/networking/api_service.dart';
import 'package:ecoshid/core/networking/dio_factory.dart';
import 'package:ecoshid/feature/devices/data/repos/devices_repo.dart';
import 'package:ecoshid/feature/devices/logic/category/category_cubit.dart';
import 'package:ecoshid/feature/devices/logic/location/location_cubit.dart';
import 'package:get_it/get_it.dart';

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
import '../../feature/devices/logic/device/device_cubit.dart';
import '../../feature/profile/data/repos/profile_repo.dart';
import '../../feature/profile/logic/change_password_cubit/change_password_cubit.dart';
import '../../feature/profile/logic/profile_cubit/profile_cubit.dart';
import '../../feature/profile/logic/update_profile_cubit/edit_profile_cubit.dart';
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

  getIt.registerLazySingleton<ProfileRepo>(() => ProfileRepo(getIt()));
  getIt.registerFactory<ProfileCubit>(() => ProfileCubit(getIt()));
  getIt.registerFactory<EditProfileCubit>(() => EditProfileCubit(getIt()));
  getIt.registerFactory<ChangePasswordCubit>(
    () => ChangePasswordCubit(getIt()),
  );

  getIt.registerLazySingleton(() => DevicesRepo(getIt()));
  getIt.registerLazySingleton<DeviceCubit>(() => DeviceCubit(getIt()));
  getIt.registerLazySingleton<LocationCubit>(
    () => LocationCubit(devicesRepo: getIt()),
  );
  getIt.registerLazySingleton<CategoryCubit>(
    () => CategoryCubit(devicesRepo: getIt()),
  );
}
