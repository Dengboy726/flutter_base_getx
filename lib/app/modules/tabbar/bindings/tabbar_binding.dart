import 'package:get/get.dart';
import '../../../data/controllers/user_controller.dart';
import '../controllers/tabbar_controller.dart';
import '../../home/controllers/home_controller.dart';
import '../../message/controllers/message_controller.dart';
import '../../profile/controllers/profile_controller.dart';

/// * 底部导航绑定类
///
/// * 继承自Bindings，负责底部导航的依赖注入
class TabBarBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut<TabBarController>(TabBarController.new)
      ..lazyPut<HomeController>(HomeController.new)
      ..lazyPut<MessageController>(MessageController.new)
      ..lazyPut<ProfileController>(ProfileController.new)
      ..lazyPut<UserController>(UserController.new);
  }
}
