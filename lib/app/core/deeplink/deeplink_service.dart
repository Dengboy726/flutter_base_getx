import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:get/get.dart';
import '../utils/logger.dart';

/// 深度链接服务类
/// 
/// 继承自GetxService，提供深度链接管理功能
/// 负责处理应用内外的链接跳转，包括：
/// - 深度链接监听和处理
/// - 应用间跳转支持
/// - 链接历史记录管理
/// - 链接验证和安全性
/// 
/// 主要功能：
/// - 应用内页面跳转
/// - 外部应用跳转
/// - 链接参数解析
/// - 链接历史记录
/// - 链接安全性验证
class DeeplinkService extends GetxService {
  /// 获取深度链接服务实例
  /// 通过GetX依赖注入获取单例实例
  static DeeplinkService get instance => Get.find<DeeplinkService>();
  
  /// AppLinks实例
  /// 用于处理深度链接的底层服务
  final AppLinks _appLinks = AppLinks();
  
  /// 链接监听订阅
  /// 用于监听和处理深度链接事件
  StreamSubscription<Uri>? _linkSubscription;
  
  // ==================== 深度链接状态 ====================
  
  /// 服务初始化状态
  /// 标识深度链接服务是否已初始化
  final RxBool isInitialized = false.obs;
  
  /// 最后一个链接
  /// 记录最近处理的深度链接
  final RxString lastLink = ''.obs;
  
  /// 链接历史记录
  /// 存储所有处理过的深度链接
  final RxList<String> linkHistory = <String>[].obs;
  
  @override
  Future<void> onInit() async {
    super.onInit();
    await initialize();
  }
  
  @override
  void onClose() {
    _linkSubscription?.cancel();
    super.onClose();
  }
  
  /// 初始化深度链接服务
  Future<void> initialize() async {
    try {
      // 监听深度链接
      _linkSubscription = _appLinks.uriLinkStream.listen(
        _handleIncomingLink,
        onError: _handleLinkError,
      );
      
      // 检查初始链接
      await _checkInitialLink();
      
      isInitialized.value = true;
      Logger.info('Deeplink service initialized successfully');
    } on Exception catch (e) {
      Logger.error(
        'Failed to initialize deeplink service',
        tag: 'DEEPLINK',
        error: e,
      );
    }
  }
  
  /// 检查初始链接
  Future<void> _checkInitialLink() async {
    try {
      final initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        await _handleIncomingLink(initialLink);
      }
    } on Exception catch (e) {
      Logger.error('Failed to check initial link', tag: 'DEEPLINK', error: e);
    }
  }
  
  /// 处理传入的深度链接
  Future<void> _handleIncomingLink(Uri uri) async {
    try {
      Logger.info('Received deeplink: $uri');
      
      lastLink.value = uri.toString();
      linkHistory.add(uri.toString());
      
      // 解析链接并导航
      await _parseAndNavigate(uri);
      
    } on Exception catch (e) {
      Logger.error('Failed to handle incoming link', tag: 'DEEPLINK', error: e);
    }
  }
  
  /// 处理链接错误
  void _handleLinkError(Object error) {
    Logger.error('Deeplink error', tag: 'DEEPLINK', error: error);
  }
  
  /// 解析链接并导航
  Future<void> _parseAndNavigate(Uri uri) async {
    try {
      final path = uri.path;
      final queryParams = uri.queryParameters;
      
      Logger.info('Parsing deeplink - Path: $path, Params: $queryParams');
      
      // 根据路径进行导航
      switch (path) {
        case '/home':
          await _navigateToHome(queryParams);
          break;
        case '/profile':
          await _navigateToProfile(queryParams);
          break;
        case '/message':
          await _navigateToMessage(queryParams);
          break;
        case '/login':
          await _navigateToLogin(queryParams);
          break;
        case '/register':
          await _navigateToRegister(queryParams);
          break;
        default:
          await _navigateToDefault(uri);
      }
      
    } on Exception catch (e) {
      Logger.error('Failed to parse and navigate', tag: 'DEEPLINK', error: e);
    }
  }
  
  /// 导航到首页
  Future<void> _navigateToHome(Map<String, String> params) async {
    try {
      await Get.offAllNamed('/tabbar');
      
      // 处理特定参数
      if (params.containsKey('tab')) {
        // 可以在这里设置特定的tab
        Logger.info('Navigating to home with tab: ${params['tab']}');
      }
      
    } on Exception catch (e) {
      Logger.error('Failed to navigate to home', tag: 'DEEPLINK', error: e);
    }
  }
  
  /// 导航到个人资料页
  Future<void> _navigateToProfile(Map<String, String> params) async {
    try {
      await Get.toNamed('/profile');
      
      // 处理特定参数
      if (params.containsKey('user_id')) {
        Logger.info('Navigating to profile for user: ${params['user_id']}');
      }
      
    } on Exception catch (e) {
      Logger.error('Failed to navigate to profile', tag: 'DEEPLINK', error: e);
    }
  }
  
  /// 导航到消息页
  Future<void> _navigateToMessage(Map<String, String> params) async {
    try {
      await Get.toNamed('/message');
      
      // 处理特定参数
      if (params.containsKey('message_id')) {
        Logger.info('Navigating to message: ${params['message_id']}');
      }
      
    } on Exception catch (e) {
      Logger.error('Failed to navigate to message', tag: 'DEEPLINK', error: e);
    }
  }
  
  /// 导航到登录页
  Future<void> _navigateToLogin(Map<String, String> params) async {
    try {
      await Get.toNamed('/login');
      
      // 处理特定参数
      if (params.containsKey('redirect')) {
        Logger.info('Login redirect to: ${params['redirect']}');
      }
      
    } on Exception catch (e) {
      Logger.error('Failed to navigate to login', tag: 'DEEPLINK', error: e);
    }
  }
  
  /// 导航到注册页
  Future<void> _navigateToRegister(Map<String, String> params) async {
    try {
      await Get.toNamed('/register');
      
      // 处理特定参数
      if (params.containsKey('invite_code')) {
        Logger.info('Register with invite code: ${params['invite_code']}');
      }
      
    } on Exception catch (e) {
      Logger.error('Failed to navigate to register', tag: 'DEEPLINK', error: e);
    }
  }
  
  /// 默认导航处理
  Future<void> _navigateToDefault(Uri uri) async {
    try {
      Logger.warning('Unknown deeplink path: ${uri.path}');
      
      // 可以显示一个通用的页面或者错误提示
      Get.snackbar(
        '深度链接',
        '未知的链接路径: ${uri.path}',
        snackPosition: SnackPosition.TOP,
      );
      
    } on Exception catch (e) {
      Logger.error(
        'Failed to handle default navigation',
        tag: 'DEEPLINK',
        error: e,
      );
    }
  }
  
  /// 生成深度链接
  String generateDeeplink({
    required String path,
    Map<String, String>? params,
  }) {
    try {
      final uri = Uri(
        scheme: 'baseflutter',
        host: 'app',
        path: path,
        queryParameters: params,
      );
      
      final link = uri.toString();
      Logger.info('Generated deeplink: $link');
      return link;
      
    } on Exception catch (e) {
      Logger.error('Failed to generate deeplink', tag: 'DEEPLINK', error: e);
      return '';
    }
  }
  
  /// 生成分享链接
  String generateShareLink({
    required String path,
    Map<String, String>? params,
  }) {
    try {
      final uri = Uri(
        scheme: 'https',
        host: 'baseflutter.app',
        path: path,
        queryParameters: params,
      );
      
      final link = uri.toString();
      Logger.info('Generated share link: $link');
      return link;
      
    } on Exception catch (e) {
      Logger.error('Failed to generate share link', tag: 'DEEPLINK', error: e);
      return '';
    }
  }
  
  /// 获取链接历史
  List<String> getLinkHistory() => List.from(linkHistory);
  
  /// 清除链接历史
  void clearLinkHistory() {
    linkHistory.clear();
    Logger.info('Deeplink history cleared');
  }
  
  /// 获取深度链接统计
  Map<String, dynamic> getDeeplinkStats() => {
        'is_initialized': isInitialized.value,
        'last_link': lastLink.value,
        'history_count': linkHistory.length,
        'recent_links': linkHistory.take(5).toList(),
      };
}
