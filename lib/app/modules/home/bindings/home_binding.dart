import 'package:get/get.dart';
import '../controllers/home_controller.dart';

/// * 首页绑定类
/// *
/// * 继承自Bindings，负责首页的依赖注入
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(HomeController.new);
  }
}
