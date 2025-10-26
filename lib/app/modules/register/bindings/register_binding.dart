import 'package:get/get.dart';
import '../controllers/register_controller.dart';

/// * 注册页绑定类
/// *
/// * 继承自Bindings，负责注册页的依赖注入
class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterController>(RegisterController.new, fenix: true);
  }
}
