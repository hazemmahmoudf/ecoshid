import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _connectionStatusController =
      StreamController<bool>.broadcast();

  Stream<bool> get connectionStatus => _connectionStatusController.stream;
  bool _hasConnection = true;

  ConnectivityService() {
    _init();
  }

  Future<void> _init() async {
    // Check initial connection
    _hasConnection = await checkConnection();
    _connectionStatusController.add(_hasConnection);

    // Listen to connectivity changes
    _connectivity.onConnectivityChanged.listen((result) async {
      final hasConnection = await _isConnected(result);
      if (_hasConnection != hasConnection) {
        _hasConnection = hasConnection;
        _connectionStatusController.add(_hasConnection);
      }
    });
  }

  Future<bool> checkConnection() async {
    try {
      final result = await _connectivity.checkConnectivity();
      return await _isConnected(result);
    } catch (e) {
      return false;
    }
  }

  Future<bool> _isConnected(List<ConnectivityResult> result) async {
    if (result.contains(ConnectivityResult.none)) {
      return false;
    }
    return true;
  }

  void dispose() {
    _connectionStatusController.close();
  }
}
