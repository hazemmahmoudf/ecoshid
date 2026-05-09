import 'package:flutter/material.dart';
import '../helper/connectivity_service.dart';
import '../networking/network_state.dart';
import 'no_internet_screen.dart';

class ConnectivityWrapper extends StatefulWidget {
  final Widget child;

  const ConnectivityWrapper({super.key, required this.child});

  @override
  State<ConnectivityWrapper> createState() => _ConnectivityWrapperState();
}

class _ConnectivityWrapperState extends State<ConnectivityWrapper> {
  final ConnectivityService _connectivityService = ConnectivityService();
  bool _hasConnection = true;

  @override
  void initState() {
    super.initState();
    _initConnectivity();
    NetworkState.isConnectionError.addListener(_onConnectionErrorChanged);
  }

  void _initConnectivity() {
    _connectivityService.connectionStatus.listen((hasConnection) {
      if (mounted) {
        setState(() {
          _hasConnection = hasConnection;
          if (hasConnection) {
            NetworkState.isConnectionError.value = false;
          }
        });
      }
    });
  }

  void _onConnectionErrorChanged() {
    if (NetworkState.isConnectionError.value && mounted) {
      setState(() {
        _hasConnection = false;
      });
    }
  }

  Future<void> _retry() async {
    final hasConnection = await _connectivityService.checkConnection();
    if (mounted) {
      setState(() {
        _hasConnection = hasConnection;
        if (hasConnection) {
          NetworkState.isConnectionError.value = false;
        }
      });
    }
  }

  @override
  void dispose() {
    NetworkState.isConnectionError.removeListener(_onConnectionErrorChanged);
    _connectivityService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_hasConnection) {
      return NoInternetScreen(onRetry: _retry);
    }
    return widget.child;
  }
}
