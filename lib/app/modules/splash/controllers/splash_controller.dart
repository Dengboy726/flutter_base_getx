import 'package:get/get.dart';
import '../../../core/utils/logger.dart';
import '../../../routes/app_routes.dart';

/// 启动页控制器类
///
/// 继承自GetxController，负责启动页的业务逻辑管理
/// 包括应用初始化、数据预加载、页面跳转等
class SplashController extends GetxController {
  /// 初始化状态
  /// 标识应用是否已完成初始化
  final RxBool isInitialized = false.obs;

  /// 加载进度
  /// 显示初始化进度（0.0 - 1.0）
  final RxDouble loadingProgress = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeApp();
  }

  /// 初始化应用
  /// 执行应用启动时的必要初始化操作
  Future<void> _initializeApp() async {
    try {
      Logger.info('开始应用初始化...');

      // 模拟初始化步骤
      await _loadAppData();
      await _initializeServices();
      await _prepareUI();

      isInitialized.value = true;
      Logger.info('应用初始化完成');

      // 延迟跳转到主页面
      await Future.delayed(const Duration(seconds: 2));

      _navigateToMain();
    } on Exception catch (e) {
      Logger.error('应用初始化失败', error: e);
    }
  }

  /// 加载应用数据
  Future<void> _loadAppData() async {
    loadingProgress.value = 0.3;
    await Future.delayed(const Duration(milliseconds: 500));
    Logger.info('应用数据加载完成');
  }

  /// 初始化服务
  Future<void> _initializeServices() async {
    loadingProgress.value = 0.6;
    await Future.delayed(const Duration(milliseconds: 500));
    Logger.info('服务初始化完成');
  }

  /// 准备UI
  Future<void> _prepareUI() async {
    loadingProgress.value = 1.0;
    await Future.delayed(const Duration(milliseconds: 300));
    Logger.info('UI准备完成');
  }

  /// 跳转到主页面
  void _navigateToMain() {
    Get.offAllNamed(AppRoutes.login);
  }
}
