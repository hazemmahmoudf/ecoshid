class ApiConstants {
  static const String apiBaseUrl =
      "https://ecoshid-apis-production-065f.up.railway.app/api/";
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

//   reports
  static const String monthUsage = "reports/monthly-usage";
  static const String weeklyConsumption = "reports/weekly";
  static const String monthlyConsumption = "reports/monthly";
  static const String yearConsumption = "reports/yearly";
  static const String topDevices = "reports/top-devices";

//notifications
  static const String registerToken = "notifications/register-token";
  static const String myNotifications = "notifications/my-notifications";
  static const String markAsRead = "notifications/{id}/mark-as-read";
  static const String toggleNotifications =
      "notifications/toggle-notifications";
}

class ApiErrors {
  static const String badRequestError = "Invalid request. Please try again.";
  static const String noContent = "Nothing to see here.";
  static const String forbiddenError = "Action not allowed.";
  static const String unauthorizedError = "Session expired. Please login again.";
  static const String notFoundError = "Content unavailable.";
  static const String conflictError = "Already exists.";
  static const String internalServerError = "Something went wrong.";
  static const String unknownError = "Unknown error.";
  static const String timeoutError = "Request timed out.";
  static const String defaultError = "An error occurred.";
  static const String cacheError = "Couldn't load data.";
  static const String noInternetError = "No internet connection.";
  static const String loadingMessage = "loading_message";
  static const String retryAgainMessage = "Tap to retry";
  static const String ok = "Ok";
}
