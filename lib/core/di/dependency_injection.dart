import 'package:dio/dio.dart';
import 'package:ecoshid/core/networking/api_service.dart';
import 'package:ecoshid/core/networking/dio_factory.dart';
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
import '../../feature/devices/data/repository/device_repo.dart';
import '../../feature/devices/logic/device_cubit/device_cubit.dart';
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

//   devices
  getIt.registerLazySingleton<DeviceRepo>(() => DeviceRepo(getIt()));
  getIt.registerFactory<DeviceCubit>(() => DeviceCubit(getIt()));

}
