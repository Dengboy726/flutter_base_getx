import 'package:get/get.dart';
import '../../../core/utils/logger.dart';
import '../controllers/login_controller.dart';

/// 登录页绑定类
///
/// 继承自Bindings，负责登录页的依赖注入
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Logger.info('LoginBinding: dependencies called');
    Logger.info('LoginBinding: Before creating LoginController');
    try {
      Get.put<LoginController>(LoginController());
      Logger.info('LoginController registered and instantiated');
      Logger.info('LoginBinding: After creating LoginController');
    } on Exception catch (e) {
      Logger.error('LoginBinding: Failed to create LoginController: $e');
    }
  }
}
