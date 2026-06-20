import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/core/routing/transitions.dart';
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
import '../../core/shared/models/device_model.dart';
import '../../feature/admin/data/models/badge_data.dart';
import '../../feature/admin/data/models/category_data.dart';
import '../../feature/admin/data/models/location_data.dart';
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

import '../../feature/device_details/presentation/screens/device_details_screen.dart';
import '../../feature/device_form/presentation/screens/added_device_screen.dart';
import '../../feature/device_form/presentation/screens/connecting_screen.dart';
import '../../feature/device_form/presentation/screens/device_form_screen.dart';
import '../../feature/device_form/presentation/screens/search_for_sensors_screen.dart';
import '../../feature/notification/logic/notification_cubit.dart';
import '../../feature/notification/presentation/ui/notifications_screen.dart';
import '../../feature/onboarding/presentation/cubit/onboard_cubit.dart';
import '../../feature/onboarding/presentation/ui/onboarding_screen.dart';

import '../../feature/plan/data/models/current_plan_response.dart';
import '../../feature/plan/presentation/screens/edit_plan_screen.dart';
import '../../feature/profile/data/repos/profile_repo.dart';
import '../../feature/profile/logic/change_password_cubit/change_password_cubit.dart';
import '../../feature/profile/logic/profile_cubit/profile_cubit.dart';
import '../../feature/profile/logic/update_profile_cubit/edit_profile_cubit.dart';
import '../../feature/profile/presentation/screens/change_password_screen.dart';
import '../../feature/profile/presentation/screens/edit_profile_screen.dart';
import '../../feature/splash/presentation/ui/splash_screen.dart';
import '../../feature/plan/presentation/screens/add_plan_screen.dart';
import '../widgets/main_layout.dart';

abstract class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.splash,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          transitionDuration: const Duration(milliseconds: 600),
          child: const SplashScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: Routes.onboarding,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: BlocProvider(create: (_) => OnboardCubit(), child: const OnboardingScreen()),
          transitionsBuilder: customNavigateAnimation,
        ),
      ),
      GoRoute(
        path: Routes.login,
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
            path: Routes.register,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(create: (context) => RegisterFormCubit(), child: const RegisterScreen()),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.forgotPassword,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(
                create: (context) => ForgetPasswordCubit(getIt<ForgetPasswordRepo>()),
                child: const ForgotPasswordScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.otp,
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
            path: Routes.resetPassword,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => NewPasswordFormCubit()),
                  BlocProvider(create: (context) => getIt<ResetPasswordCubit>()),
                ],
                child: const CreateNewPasswordScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.success,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const SuccessScreen(),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.mainLayout,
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
                path: '${Routes.deviceDetails}/:id',
                builder: (context, state) {
                  return DeviceDetailsScreen(deviceId: state.pathParameters['id']!);
                },
              ),
              GoRoute(
                path: Routes.addNewDevice,
                pageBuilder: (context, state) {
                  String? deviceId;
                  DeviceModel? device;

                  if (state.extra is DeviceModel) {
                    device = state.extra as DeviceModel;
                    deviceId = device.id;
                  } else if (state.extra is Map<String, dynamic>) {
                    final data = state.extra as Map<String, dynamic>;
                    deviceId = data["deviceId"];
                  }

                  return CustomTransitionPage(
                    key: state.pageKey,
                    transitionDuration: const Duration(milliseconds: 450),
                    reverseTransitionDuration: const Duration(milliseconds: 450),
                    child: DeviceFormScreen(id: deviceId, device: device),
                    transitionsBuilder: deviceFormTransition,
                  );
                },
              ),
              GoRoute(path: Routes.connecting, builder: (context, state) => const ConnectingScreen()),
              GoRoute(path: Routes.searchForSensors, builder: (context, state) => const SearchForSensorsScreen()),
              GoRoute(
                path: Routes.addedDevice,
                pageBuilder: (context, state) => CustomTransitionPage(
                  key: state.pageKey,
                  child: const AddedDeviceScreen(),
                  transitionsBuilder: customNavigateAnimation,
                ),
              ),
            ],
          ),
          GoRoute(
            path: Routes.editProfile,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(create: (context) => EditProfileCubit(getIt<ProfileRepo>())..loadFromCache()),
                  BlocProvider(create: (context) => getIt<ProfileCubit>()),
                ],
                child: const EditProfileScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.changePassword,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(create: (context) => getIt<ChangePasswordCubit>()),
                  BlocProvider(create: (_) => NewPasswordFormCubit()),
                ],
                child: const ChangePasswordScreen(),
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.addPlan,
            pageBuilder: (context, state) {
              CurrentPlanResponse? planResponse;
              if (state.extra is CurrentPlanResponse) {
                planResponse = state.extra as CurrentPlanResponse;
              } else if (state.extra is Map<String, dynamic>) {
                planResponse = CurrentPlanResponse.fromJson(state.extra as Map<String, dynamic>);
              }
              return CustomTransitionPage(
                key: state.pageKey,
                child: AddPlanScreen(planResponse: planResponse),
                transitionsBuilder: customNavigateAnimation,
              );
            },
          ),
          GoRoute(
            path: Routes.editPlan,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const EditPlanScreen(),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.privacyPolicy,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const PrivacyPolicyScreen(),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          
          GoRoute(
            path: Routes.notifications,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
                child: BlocProvider(
                  create: (_) => getIt<NotificationCubit>(),
                  child: const NotificationsScreen(),
                ),
                transitionsBuilder: customNavigateAnimation,
              ),
            ),
          
          GoRoute(
            path: Routes.adminHome,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(create: (context) => getIt<AuthCubit>(), child: const AdminHomeScreen()),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.adminCategories,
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
            path: Routes.addCategories,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(create: (context) => AddCategoryCubit(getIt()), child: const AddCategoriesScreen()),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: '${Routes.editCategories}/:categoryId',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: EditCategoriesScreen(
                category: state.extra as CategoryData,
                categoryId: state.pathParameters['categoryId'] ?? '',
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.adminBadges,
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
            path: Routes.addBadges,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(create: (context) => AddBadgeCubit(getIt()), child: const AddBadgesScreen()),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: '${Routes.editBadges}/:badgeId',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: EditBadgesScreen(badge: state.extra as BadgeData, badgeId: state.pathParameters['badgeId'] ?? ''),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: Routes.adminLocations,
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
            path: Routes.addLocations,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: BlocProvider(create: (context) => getIt<AddLocationCubit>(), child: const AddLocationsScreen()),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
          GoRoute(
            path: '${Routes.editLocations}/:locationId',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: EditLocationsScreen(
                locationId: state.pathParameters['locationId'] ?? '',
                location: state.extra as LocationData,
              ),
              transitionsBuilder: customNavigateAnimation,
            ),
          ),
        ],
      ),
    ],
  );
}
