import 'package:get/get.dart';
import '../controllers/settings_controller.dart';

/// * 设置页绑定类
/// *
/// * 继承自Bindings，负责设置页的依赖注入
class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsController>(SettingsController.new);
  }
}
