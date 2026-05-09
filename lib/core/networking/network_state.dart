import 'package:flutter/material.dart';

class NetworkState {
  static final ValueNotifier<String?> serverErrorMessage = ValueNotifier<String?>(null);
  
  /// Triggered when a physical connection error occurs to show NoInternetScreen
  static final ValueNotifier<bool> isConnectionError = ValueNotifier<bool>(false);
  
  static bool get hasServerError => serverErrorMessage.value != null;
}
