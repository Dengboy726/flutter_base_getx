import 'package:get/get.dart';

import '../controllers/user_controller.dart';
import '../servises/auth_api.dart';

/// 用户状态管理绑定类
///
/// 负责用户控制器的依赖注入
class ServiseBinding extends Bindings {
  @override
  void dependencies() {
    // 注册用户控制器为单例
    Get
      ..lazyPut<UserController>(UserController.new, fenix: true)
      ..lazyPut<AuthApiService>(AuthApiService.new, fenix: true);
  }
}
