

import 'package:get/get.dart';
import '../../../core/utils/logger.dart';
import '../controllers/splash_controller.dart';

/// 启动页绑定类
/// 
/// 继承自Bindings，负责启动页的依赖注入
class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Logger.info('SplashBinding: dependencies called');
    Get.put<SplashController>(SplashController());
    Logger.info('SplashController registered and instantiated');
  }
}
