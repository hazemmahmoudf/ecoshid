class ApiConstants {
  static const String apiBaseUrl =
      "https://ecoshid-apis-production-0757.up.railway.app/api/";
  static const String login = "auth/login";
  static const String signup = "auth/signup";
  static const String forgetPassword = "auth/forgot-password";
  static const String resetCode = "auth/verify-reset-code";
  static const String resetPassword = "auth/reset-password";
  static const String logout = "auth/logout";
  static const String profile = "users/profile";
  static const String changePassword = "users/profile/change-password";

  // DEVICES
  static const String getDevices = "devices";
  static const String addDevice = "devices";
  static const String deleteDevice = "devices/{deviceId}";
  static const String updateDevice = "devices/{deviceId}";
  static const String getDeviceById = "devices/{deviceId}";
  static const String getDeviceRecommendation='devices/{deviceId}/recommendation';
  static const String updateDeviceStatus = "devices/{deviceId}/status";
  static const String getDeviceHealth = "devices/{deviceId}/health";

  // CATEGORIES
  static const String addCategory = "categories";
  static const String getCategories = "categories";
  static const String getCategory = "categories/{id}";
  static const String deleteCategory = "categories/{id}";
  static const String putCategory = "categories/{id}";

  // LOCATIONS
  static const String addLocation = "locations";
  static const String getLocations = "locations";
  static const String getLocation = "locations/{id}";
  static const String deleteLocation = "locations/{id}";
  static const String putLocation = "locations/{id}";


  // BADGES
  static const String addBadges = "badges";
  static const String getBadges = "badges";
  static const String getBadge = "badges/{id}";
  static const String deleteBadge = "badges/{id}";
  static const String putBadge = "badges/{id}";
  static const String assignBadge = "badges/assign";

  //home
  static const String getDashboard = "dashboard";

  //plan
  static const String getCurrentPlan = "plans/current";
  static const String getPlans = "plans";
  static const String addPlan = "plans";
  static const String getPlan = "plans/{id}";
  static const String deletePlan = "plans/{id}";
  static const String putPlan = "plans/{id}";


}

class ApiErrors {
  static const String badRequestError = "badRequestError";
  static const String noContent = "noContent";
  static const String forbiddenError = "forbiddenError";
  static const String unauthorizedError = "unauthorizedError";
  static const String notFoundError = "notFoundError";
  static const String conflictError = "conflictError";
  static const String internalServerError = "internalServerError";
  static const String unknownError = "unknownError";
  static const String timeoutError = "timeoutError";
  static const String defaultError = "Error";
  static const String cacheError = "cacheError";
  static const String noInternetError = "noInternetError";
  static const String loadingMessage = "loading_message";
  static const String retryAgainMessage = "retry_again_message";
  static const String ok = "Ok";
}
