import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();
  StreamController<bool> _connectionStatusController = StreamController<bool>.broadcast();

  Stream<bool> get connectionStream => _connectionStatusController.stream;
  bool _isConnected = true;

  ConnectivityService() {
    _init();
  }

  Future<void> _init() async {
    // Verificar estado inicial
    final connectivityResult = await _connectivity.checkConnectivity();
    _isConnected = _isConnectedResult(connectivityResult);
    _connectionStatusController.add(_isConnected);

    // Escuchar cambios
    _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
      final newStatus = _isConnectedResult(result);
      if (newStatus != _isConnected) {
        _isConnected = newStatus;
        _connectionStatusController.add(_isConnected);
      }
    });
  }

  bool _isConnectedResult(ConnectivityResult result) {
    return result != ConnectivityResult.none;
  }

  Future<bool> checkConnection() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    _isConnected = _isConnectedResult(connectivityResult);
    return _isConnected;
  }

  bool get isConnected => _isConnected;

  void dispose() {
    _connectionStatusController.close();
  }
}