// ignore_for_file: avoid_print, unused_local_variable

import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/pref_keys.dart';
import '../../../../core/helper/fcm_token_helper.dart';
import '../../../../core/helper/functions/notification_permission.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/model/badge_model.dart';
import '../../data/model/profile_response.dart';
import '../../data/repos/profile_repo.dart';
import '../../data/model/user_model.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo _profileRepo;

  ProfileResponse? _cachedProfile;
  bool isLoaded = false;

  ProfileCubit(this._profileRepo) : super(const ProfileState.initial());

  ProfileResponse? get cachedProfile => _cachedProfile;

  // -------- FORCE RELOAD PROFILE --------
  Future<void> forceReloadProfile() async {
    isLoaded = false;
    await fetchAndCacheProfile();
  }

  // -------- FETCH PROFILE FROM API AND CACHE --------
  Future<void> fetchAndCacheProfile() async {
    if (isLoaded || isClosed) return;

    isLoaded = true;

    final result = await _profileRepo.getProfile();

    if (isClosed) return;

    result.when(
      success: (profileResponse) async {
        final prefs = await SharedPreferences.getInstance();

        // Use backend value directly without permission checks
        // to avoid toggle switching unexpectedly
        final cachedNotificationEnabled = prefs.getBool('notificationEnabled');

        // Priority: backend value > cache > false
        var notificationEnabled = profileResponse.data?.notificationEnabled;
        notificationEnabled ??= cachedNotificationEnabled ?? false;

        // Update cached profile with backend notificationEnabled
        _cachedProfile = profileResponse.copyWith(
          data: profileResponse.data?.copyWith(
            notificationEnabled: notificationEnabled,
          ),
        );
        _cachedProfile = profileResponse;
        final user = profileResponse.data;

        await prefs.setString(PrefKeys.id, user?.id ?? '');
        await prefs.setString(PrefKeys.name, user?.name ?? '');
        await prefs.setString(PrefKeys.username, user?.username ?? '');
        await prefs.setString(PrefKeys.email, user?.email ?? '');
        await prefs.setString(PrefKeys.address, user?.address ?? '');
        await prefs.setString(PrefKeys.gender, user?.gender ?? '');
        await prefs.setString(PrefKeys.phone, user?.phone ?? '');
        await prefs.setString(PrefKeys.role, user?.role ?? '');
        await prefs.setString(PrefKeys.dateOfBirth, user?.dateOfBirth?.toIso8601String() ?? '');
        await prefs.setBool('notificationEnabled', notificationEnabled);
        print('💾 Saved to cache: notificationEnabled = $notificationEnabled');


        if (user?.badges?.isNotEmpty ?? false) {
          final badgesJson = user!.badges!.map((e) => e.toJson()).toList();

          await prefs.setString(PrefKeys.badges, jsonEncode(badgesJson));
        }

        print('💾 Profile saved to cache');

        if (!isClosed) {
          emit(ProfileState.success(_cachedProfile!));
        }
      },
      failure: (error) {
        emit(ProfileState.error(error.apiErrorModel));
      },
    );
  }

  // -------- LOAD PROFILE FROM CACHE --------
  Future<void> loadProfileFromCache() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedUsername = prefs.getString(PrefKeys.username);
   final cachedNotificationEnabled =
        prefs.getBool('notificationEnabled') ?? false;

    print(
      '📖 Loading profile from cache: notificationEnabled = $cachedNotificationEnabled',
    );
    if (isClosed) return;

    if (cachedUsername != null && cachedUsername.isNotEmpty) {
      final cachedDate = prefs.getString(PrefKeys.dateOfBirth);

      DateTime? parsedDate;
      if (cachedDate != null && cachedDate.isNotEmpty) {
        parsedDate = DateTime.tryParse(cachedDate);
      }

      final cachedBadges = prefs.getString(PrefKeys.badges);
      List<BadgeModel>? parsedBadges;

      if (cachedBadges != null && cachedBadges.isNotEmpty) {
        try {
          final List<dynamic> decoded = jsonDecode(cachedBadges);

          parsedBadges = decoded.map((e) => BadgeModel.fromJson(e as Map<String, dynamic>)).toList();
        } catch (e) {
          print('Error parsing badges from cache: $e');
        }
      }

      _cachedProfile = ProfileResponse(
        data: UserModel(
          id: prefs.getString(PrefKeys.id),
          name: prefs.getString(PrefKeys.name),
          username: cachedUsername,
          email: prefs.getString(PrefKeys.email),
          address: prefs.getString(PrefKeys.address),
          gender: prefs.getString(PrefKeys.gender),
          phone: prefs.getString(PrefKeys.phone),
          role: prefs.getString(PrefKeys.role),
          dateOfBirth: parsedDate,
          badges: parsedBadges,
          notificationEnabled: cachedNotificationEnabled,
        ),
      );

      emit(ProfileState.success(_cachedProfile!));
    }
  }

  void updateUsername(String newName) {
    if (isClosed) return;

    _cachedProfile = _cachedProfile?.copyWith(data: _cachedProfile!.data?.copyWith(username: newName));

    if (isClosed) return;

    if (_cachedProfile != null) {
      emit(ProfileState.success(_cachedProfile!));
    }
  }

  void updateName(String newName) {
    if (isClosed) return;

    _cachedProfile = _cachedProfile?.copyWith(data: _cachedProfile!.data?.copyWith(name: newName));

    if (isClosed) return;

    if (_cachedProfile != null) {
      emit(ProfileState.success(_cachedProfile!));
    }
  }

  // -------- TOGGLE NOTIFICATIONS --------
  Future<ApiResult<String>> toggleNotifications({
    required bool isEnabling,
    required NotificationPermissionStatus permissionStatus,
  }) async {
    if (isClosed) return ApiResult.failure(ErrorHandler.handle('Cubit closed'));

    // If user is trying to ENABLE notifications, check permission first
    if (isEnabling) {
      // If permission not granted, don't proceed with API call or update UI
      if (permissionStatus != NotificationPermissionStatus.granted) {
        return ApiResult.failure(
          ErrorHandler.handle('Permission required to enable notifications'),
        );
      }
    }

    // Store the current state for potential rollback
    final previousState = _cachedProfile?.data?.notificationEnabled ?? false;

    // Show loading state (optional - keeps current toggle position during API call)
    // Don't do optimistic update to avoid state sync issues

    final result = await _profileRepo.toggleNotifications();

    if (isClosed) return ApiResult.failure(ErrorHandler.handle('Cubit closed'));

    return result.when(
      success: (response) async {
        // Update the state with backend response (this is the source of truth)
        if (_cachedProfile != null && response.notificationEnabled != null) {
          final newNotificationState = response.notificationEnabled!;

          _cachedProfile = _cachedProfile!.copyWith(
            data: _cachedProfile!.data?.copyWith(
              notificationEnabled: newNotificationState,
            ),
          );

          // Persist to SharedPreferences immediately
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool('notificationEnabled', newNotificationState);

          // Emit new state
          if (!isClosed) {
            emit(ProfileState.success(_cachedProfile!));
          }

          // If notifications were enabled, re-register FCM token
          if (newNotificationState == true) {
            await FcmTokenHelper.registerFcmToken();
          }
        }

        final message =
            response.message ??
            'Notifications ${response.notificationEnabled == true ? 'enabled' : 'disabled'}';
        return ApiResult.success(message);
      },
      failure: (error) {
        // No need to revert since we didn't do optimistic update
        return ApiResult.failure(error);
      },
    );
  }
}
