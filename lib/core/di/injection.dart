import 'package:ecoshid/feature/auth/presentation/cubit/register/register_cubit.dart';
import 'package:get_it/get_it.dart';
import '../../feature/auth/presentation/cubit/login/login_cubit.dart';
import '../../feature/auth/presentation/cubit/new_password/new_password_cubit.dart';
import '../../feature/auth/presentation/cubit/otp/otp_cubit.dart';
import '../../feature/onboarding/presentation/cubit/onboard_cubit.dart';
import '../../feature/reports/presentation/cubit/reports_cubit.dart';

final GetIt sl = GetIt.instance;

class Injection {
 void init() {
   //   auth
   sl.registerFactory(() => OtpCubit());
   sl.registerFactory(() => LoginCubit());
   sl.registerFactory(() =>NewPasswordCubit());
   sl.registerFactory(() =>RegisterCubit());
// Home
// plan
// reports
 sl.registerFactory(() => ReportsCubit());
// profile
// notification
// onboarding
   sl.registerFactory(() => OnboardCubit());
// splash
// device details
// add new device
}}
