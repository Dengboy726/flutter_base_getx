import 'package:get/get.dart';

import '../../../data/controllers/language_controller.dart';
import '../../../data/controllers/theme_controller.dart';
import '../controllers/profile_controller.dart';

/// * 个人中心绑定类
/// *
/// * 继承自Bindings，负责个人中心的依赖注入
class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut<ProfileController>(ProfileController.new)
      ..lazyPut<ThemeController>(ThemeController.new)
      ..lazyPut<LanguageController>(LanguageController.new);
  }
}
