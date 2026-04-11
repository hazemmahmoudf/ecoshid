// ignore_for_file: unused_local_variable

import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:ecoshid/feature/admin/presentation/badges_screen.dart';
import 'package:ecoshid/feature/admin/presentation/categories_screen.dart';
import 'package:ecoshid/feature/admin/presentation/edit_badges_screen.dart';
import 'package:ecoshid/feature/admin/presentation/edit_categories_screen.dart';
import 'package:ecoshid/feature/admin/presentation/edit_locations_screen.dart';
import 'package:ecoshid/feature/auth/logic/login_cubit/auth_cubit.dart';
import 'package:ecoshid/feature/auth/logic/reset_code_cubit/reset_code_cubit.dart';
import 'package:ecoshid/feature/auth/logic/reset_password_cubit/reset_password_cubit.dart';
import 'package:ecoshid/feature/profile/presentation/screens/privacy_policy_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../feature/admin/logic/add_badge_cubit/add_badge_cubit.dart';
import '../../feature/admin/logic/add_category_cubit/add_category_cubit.dart';
import '../../feature/admin/logic/badges_cubit/badges_cubit.dart';
import '../../feature/admin/logic/categories_cubit/categories_cubit.dart';
import '../../feature/admin/logic/delete_badge_cubit/delete_badge_cubit.dart';
import '../../feature/admin/logic/delete_category_cubit/delete_category_cubit.dart';
import '../../feature/admin/logic/add_location_cubit/add_location_cubit.dart';
import '../../feature/admin/logic/locations_cubit/locations_cubit.dart';
import '../../feature/admin/logic/delete_location_cubit/delete_location_cubit.dart';
import '../../feature/admin/presentation/add_badges_screen.dart';
import '../../feature/admin/presentation/add_categories_screen.dart';
import '../../feature/admin/presentation/add_locations_screen.dart';
import '../../feature/admin/presentation/admin_home_screen.dart';
import '../../feature/admin/presentation/locations_screen.dart';
import '../../feature/auth/data/repos/forget_password_repo.dart';
import '../../feature/auth/logic/forget_password_cubit/forget_password_cubit.dart';
import '../../feature/auth/logic/register_cubit/register_cubit.dart';
import '../../feature/auth/presentation/cubit/login_form/login_form_cubit.dart';
import '../../feature/auth/presentation/cubit/new_password_form/new_password_form_cubit.dart';
import '../../feature/auth/presentation/cubit/otp_form/otp_form_cubit.dart';
import '../../feature/auth/presentation/cubit/register_form/register_form_cubit.dart';
import '../../feature/auth/presentation/ui/screens/login_screen.dart';
import '../../feature/auth/presentation/ui/screens/register_screen.dart';
import '../../feature/auth/presentation/ui/screens/forgot_password_screen.dart';
import '../../feature/auth/presentation/ui/screens/otp_verification_screen.dart';
import '../../feature/auth/presentation/ui/screens/success_screen.dart';
import '../../feature/auth/presentation/ui/screens/create_new_password_screen.dart';


import '../../feature/devices/data/models/device_model.dart';
import '../../feature/devices/logic/category/category_cubit.dart';
import '../../feature/devices/logic/device/device_cubit.dart';
import '../../feature/devices/logic/location/location_cubit.dart';
import '../../feature/devices/presentation/screens/device_details_screen.dart';
import '../../feature/onboarding/presentation/cubit/onboard_cubit.dart';
import '../../feature/onboarding/presentation/ui/onboarding_screen.dart';

import '../../feature/plan/presentation/screens/edit_plan_screen.dart';
import '../../feature/profile/data/repos/profile_repo.dart';
import '../../feature/profile/logic/change_password_cubit/change_password_cubit.dart';
import '../../feature/profile/logic/profile_cubit/profile_cubit.dart';
import '../../feature/profile/logic/update_profile_cubit/edit_profile_cubit.dart';
import '../../feature/profile/presentation/screens/change_password_screen.dart';
import '../../feature/profile/presentation/screens/edit_profile_screen.dart';
import '../../feature/splash/presentation/ui/splash_screen.dart';
import '../../feature/devices/presentation/screens/add_new_device_screen.dart';
import '../../feature/devices/presentation/screens/search_for_sensors_screen.dart';
import '../../feature/devices/presentation/screens/connecting_screen.dart';
import '../../feature/devices/presentation/screens/added_device_screen.dart';
import '../../feature/plan/presentation/screens/add_plan_screen.dart';
import '../../feature/notification/presentation/ui/notification_screen.dart';
import '../widgets/main_layout.dart';

abstract class AppRouter {
  static const kSplash = '/';
  static const kOnboarding = '/onboarding';
  static const kLogin = '/login';
  static const kRegister = '/register';
  static const kForgot = '/forgot';
  static const kOtp = '/otp';
  static const kResetPassword = '/rest_password';
  static const kSuccess = '/success';
  static const kMainLayout = '/mainLayout';
  static const kDeviceDetails = '/deviceDetails';
  static const kAddPlan = '/addPlan';
  static const kEditPlan = '/editPlan';
  static const kEditProfile = '/edit-profile';
  static const kChangePassword = '/change-password';
  static const kPrivacyPolicy = '/privacy-policy';
  static const kAddNewDevice = '/addNewDevice';
  static const kSearchForSensors = '/searchForSensors';
  static const kDeviceNearby = '/deviceNearby';
  static const kConnecting = '/connecting';
  static const kAddedDevice = '/addedDevice';
  static const kNotification = '/notification';
  static const kAdminHome = '/adminHome';
  static const kAdminCategories = '/adminCategories';
  static const kAddCategories = '/addCategories';
  static const kEditCategories = '/editCategories';
  static const kAdminBadges = '/adminBadges';
  static const kAddBadges = '/addBadges';
  static const kEditBadges = '/editBadges';
  static const kAdminLocations = '/adminLocations';
  static const kAddLocations = '/addLocations';
  static const kEditLocations = '/editLocations';

  static final router = GoRouter(
    initialLocation: kSplash,
    routes: [
      GoRoute(
        path: kSplash,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const SplashScreen(),
          transitionsBuilder: customNavigateAnimation,
        ),
      ),
      GoRoute(
        path: kOnboarding,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: BlocProvider(
            create: (_) => OnboardCubit(),
            child: const OnboardingScreen(),
          ),
          transitionsBuilder: customNavigateAnimation,
        ),
      ),
      GoRoute(
        path: kLogin,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => LoginFormCubit()),
              BlocProvider(create: (context) => getIt<AuthCubit>()),
            ],
            child: const LoginScreen(),
          ),
          transitionsBuilder: customNavigateAnimation,
        ),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MultiBlocProvider(
            providers: [BlocProvider(create: (_) => getIt<RegisterCubit>())],
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: kRegister,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(
                create: (context) => RegisterFormCubit(),
                child: const RegisterScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kForgot,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(
                create: (context) =>
                    ForgetPasswordCubit(getIt<ForgetPasswordRepo>()),
                child: const ForgotPasswordScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kOtp,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => getIt<ForgetPasswordCubit>()),
                  BlocProvider(create: (_) => OtpFormCubit()),
                  BlocProvider(create: (context) => getIt<ResetCodeCubit>()),
                ],
                child: const OtpVerificationScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kResetPassword,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => NewPasswordFormCubit()),
                  BlocProvider(
                    create: (context) => getIt<ResetPasswordCubit>(),
                  ),
                ],
                child: const CreateNewPasswordScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kSuccess,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const SuccessScreen(),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kMainLayout,
            pageBuilder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              final initialIndex = extra?['initialIndex'] ?? 0;
              final fromLogin = extra?['fromLogin'] ?? false;
              final isNewUser = extra?['isNewUser'] ?? false;
              final successMessage = extra?['message'];

              return CustomTransitionPage(
                key: state.pageKey,
                child: MainLayout(
                  initialIndex: initialIndex,
                  fromLogin: fromLogin,
                  isNewUser: isNewUser,
                  successMessage: successMessage,
                ),
                transitionsBuilder: customNavigateAnimation,
              );
            },
            routes: [
              GoRoute(
                path: '$kDeviceDetails/:id',
                builder: (context, state) {
                  return BlocProvider.value(
                    value: getIt<DeviceCubit>(),
                    child: DeviceDetailsScreen(
                      deviceId: state.pathParameters['id']!,
                    ),
                  );
                },
              ),
              GoRoute(
                path: kAddNewDevice,
                pageBuilder: (context, state) {
                  final data = state.extra as Map<String, dynamic>?;
                  final String? deviceId = data?["deviceId"];
                  final DeviceModel? device = data?["device"] ;

                  return CustomTransitionPage(
                    key: state.pageKey,
                    transitionDuration: const Duration(milliseconds: 450),
                    reverseTransitionDuration: Duration(milliseconds: 450),
                    child: MultiBlocProvider(
                      providers: [
                        BlocProvider.value(value: getIt<DeviceCubit>()),
                        BlocProvider.value(value: getIt<CategoryCubit>()),
                        BlocProvider.value(value: getIt<LocationCubit>()),
                      ],
                      child: AddNewDeviceScreen(id: deviceId, device: device),
                    ),

                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          final curved = CurvedAnimation(
                            parent: animation,
                            curve: Curves.easeOutCubic,
                            reverseCurve: Curves.easeOutCubic,
                          );

                          return FadeTransition(
                            opacity: Tween<double>(
                              begin: 0.0,
                              end: 1.0,
                            ).animate(curved),

                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(
                                  0,
                                  0.08,
                                ),
                                end: Offset.zero,
                              ).animate(curved),

                              child: child,
                            ),
                          );
                        },
                  );
                },
              ),
              GoRoute(
                path: kConnecting,
                builder: (context, state) {
                  return const ConnectingScreen();
                },
              ),
              GoRoute(
                path: kSearchForSensors,
                builder: (context, state) {
                  return const SearchForSensorsScreen();
                },
              ),

              GoRoute(
                path: kAddedDevice,
                pageBuilder: (context, state) {
                  final data = state.extra as Map<String, dynamic>?;
                  // final cubit = data?["cubit"] ?? getIt<DeviceCubit>();

                  return CustomTransitionPage(
                    key: state.pageKey,
                    child: AddedDeviceScreen(),
                    transitionsBuilder: customNavigateAnimation,
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: AppRouter.kEditProfile,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (context) =>
                        EditProfileCubit(getIt<ProfileRepo>())..loadFromCache(),
                  ),
                  BlocProvider(create: (context) => getIt<ProfileCubit>()),
                ],
                child: const EditProfileScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kChangePassword,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (context) => getIt<ChangePasswordCubit>(),
                  ),
                  BlocProvider(create: (_) => NewPasswordFormCubit()),
                ],
                child: const ChangePasswordScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kAddPlan,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const AddPlanScreen(),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
            GoRoute(
            path: kEditPlan,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const EditPlanScreen(),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kPrivacyPolicy,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const PrivacyPolicyScreen(),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kNotification,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const NotificationScreen(),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),

          GoRoute(
            path: kAdminHome,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(
                create: (context) => getIt<AuthCubit>(),
                child: const AdminHomeScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kAdminCategories,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [

                  BlocProvider(create: (_) => getIt<CategoriesCubit>()),
                  BlocProvider(create: (_) => getIt<DeleteCategoryCubit>()),
                ],
                child: const CategoriesScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kAddCategories,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(
                create: (context) => AddCategoryCubit(getIt()),
                child: const AddCategoriesScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: '$kEditCategories/:categoryId',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: EditCategoriesScreen(
                categoryId: state.pathParameters['categoryId'] ?? '',
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kAdminBadges,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => getIt<BadgesCubit>()),
                  BlocProvider(create: (_) => getIt<DeleteBadgeCubit>()),
                ],
                child: const BadgesScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kAddBadges,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(
                create: (context) => AddBadgeCubit(getIt()),
                child: const AddBadgesScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: '$kEditBadges/:badgeId',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: EditBadgesScreen(
                badgeId: state.pathParameters['badgeId'] ?? '',
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kAdminLocations,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => getIt<LocationsCubit>()),
                  BlocProvider(create: (_) => getIt<DeleteLocationCubit>()),
                ],
                child: const LocationsScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: kAddLocations,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(
                create: (context) => getIt<AddLocationCubit>(),
                child: const AddLocationsScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: '$kEditLocations/:locationId',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: EditLocationsScreen(
                locationId: state.pathParameters['locationId'] ?? '',
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
        ],
      ),
    ],
  );
}

Widget customNavigateAnimation(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  const begin = Offset(1.0, 0.0);
  const end = Offset.zero;
  const curve = Curves.easeInOutCubic;

  final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
  final offsetAnimation = animation.drive(tween);

  return SlideTransition(
    position: offsetAnimation,
    child: FadeTransition(opacity: animation, child: child),
  );
}
