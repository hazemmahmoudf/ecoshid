import 'package:flutter/material.dart';
import '../helper/connectivity_service.dart';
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
  }

  void _initConnectivity() {
    _connectivityService.connectionStatus.listen((hasConnection) {
      if (mounted) {
        setState(() {
          _hasConnection = hasConnection;
        });
      }
    });
  }

  Future<void> _retry() async {
    final hasConnection = await _connectivityService.checkConnection();
    if (mounted) {
      setState(() {
        _hasConnection = hasConnection;
      });
    }
  }

  @override
  void dispose() {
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
