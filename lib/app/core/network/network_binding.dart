import 'package:get/get.dart';
import 'dio_client.dart';
import 'network_monitor.dart';
import '../utils/logger.dart';

/// 网络服务绑定类
///
/// 负责注册所有网络相关的服务为单例
class NetworkBinding extends Bindings {
  @override
  void dependencies() {
    Logger.info('初始化网络服务绑定');

    // 注册网络监控器
    Get
      ..put<NetworkMonitor>(NetworkMonitor(), permanent: true)

      // 注册 DioClient 为单例
      ..put<DioClient>(DioClient(), permanent: true);

    Logger.info('网络服务绑定完成');
  }
}
