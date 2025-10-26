import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

import '../utils/logger.dart';

/// 网络状态监控器类
/// 
/// 继承自GetxController，负责网络状态监控
class NetworkMonitor extends GetxController {
  /// 获取网络监控器实例
  static NetworkMonitor get instance => Get.find<NetworkMonitor>();
  
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  
  /// 网络连接状态
  final RxBool isConnected = false.obs;
  
  /// 连接类型
  final RxString connectionType = 'none'.obs;
  
  /// 在线状态
  final RxBool isOnline = false.obs;
  
  /// 网络速度
  final RxDouble networkSpeed = 0.0.obs;
  
  /// 网络延迟
  final RxInt latency = 0.obs;
  
  @override
  void onInit() {
    super.onInit();
    _initNetworkMonitoring();
    Logger.logAppState('network_monitor_initialized');
  }
  
  @override
  void onClose() {
    _connectivitySubscription?.cancel();
    super.onClose();
  }
  
  /// 初始化网络监控
  void _initNetworkMonitoring() {
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      _onConnectivityChanged,
      onError: (error) {
        Logger.error(
          'Network connectivity error',
          tag: 'NETWORK_MONITOR',
          error: error,
        );
      },
    );
    
    // 初始检查
    _checkInitialConnectivity();
  }
  
  /// 检查初始网络状态
  Future<void> _checkInitialConnectivity() async {
    try {
      final connectivityResults = await _connectivity.checkConnectivity();
      await _onConnectivityChanged(connectivityResults);
    } on Exception catch (e) {
      Logger.error(
        'Initial connectivity check failed',
        tag: 'NETWORK_MONITOR',
        error: e,
      );
    }
  }
  
  /// 网络状态变化处理
  Future<void> _onConnectivityChanged(List<ConnectivityResult> results) async {
    final hasConnection = results.isNotEmpty && 
        !results.contains(ConnectivityResult.none);
    
    isConnected.value = hasConnection;
    
    if (hasConnection) {
      connectionType.value = _getConnectionTypeString(results.first);
      await _checkInternetConnectivity();
    } else {
      connectionType.value = 'none';
      isOnline.value = false;
    }
    
    Logger.logAppState('network_status_changed', data: {
      'is_connected': hasConnection,
      'connection_type': connectionType.value,
      'is_online': isOnline.value,
    },);
  }
  
  /// 检查实际网络连接
  Future<void> _checkInternetConnectivity() async {
    try {
      final stopwatch = Stopwatch()..start();
      final result = await InternetAddress.lookup('google.com');
      stopwatch.stop();
      
      isOnline.value = result.isNotEmpty && result[0].rawAddress.isNotEmpty;
      latency.value = stopwatch.elapsedMilliseconds;
      
      if (isOnline.value) {
        await _measureNetworkSpeed();
      }
    } on Exception {
      isOnline.value = false;
      Logger.warning(
        'Internet connectivity check failed',
        tag: 'NETWORK_MONITOR',
      );
    }
  }
  
  /// 测量网络速度
  Future<void> _measureNetworkSpeed() async {
    try {
      final stopwatch = Stopwatch()..start();
      final client = HttpClient();
      
      final request = await client.getUrl(Uri.parse('https://httpbin.org/bytes/1024'));
      final response = await request.close();
      
      stopwatch.stop();
      
      if (response.statusCode == 200) {
        // 简单的速度计算 (1KB / 时间)
        final speed = 1024.0 / (stopwatch.elapsedMilliseconds / 1000.0);
        networkSpeed.value = speed;
      }
      
      client.close();
    } on Exception {
      Logger.warning(
        'Network speed measurement failed',
        tag: 'NETWORK_MONITOR',
      );
    }
  }
  
  /// 获取连接类型字符串
  String _getConnectionTypeString(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.wifi:
        return 'wifi';
      case ConnectivityResult.mobile:
        return 'mobile';
      case ConnectivityResult.ethernet:
        return 'ethernet';
      case ConnectivityResult.bluetooth:
        return 'bluetooth';
      case ConnectivityResult.vpn:
        return 'vpn';
      case ConnectivityResult.other:
        return 'other';
      case ConnectivityResult.none:
        return 'none';
    }
  }
  
  /// 获取网络状态信息
  Map<String, dynamic> getNetworkInfo() => {
        'is_connected': isConnected.value,
        'connection_type': connectionType.value,
        'is_online': isOnline.value,
        'network_speed': networkSpeed.value,
        'latency': latency.value,
      };
  
  /// 检查是否在线
  bool get isOnlineNow => isOnline.value;
  
  /// 检查是否有网络连接
  bool get hasConnection => isConnected.value;
  
  /// 获取连接类型
  String get currentConnectionType => connectionType.value;
  
  /// 获取网络延迟
  int get currentLatency => latency.value;
  
  /// 获取网络速度
  double get currentNetworkSpeed => networkSpeed.value;
}
