import 'package:get/get.dart';
import '../controllers/message_controller.dart';

/// * 消息页绑定类
/// *
/// * 继承自Bindings，负责消息页的依赖注入
class MessageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessageController>(MessageController.new);
  }
}
