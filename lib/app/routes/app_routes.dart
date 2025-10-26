/**
 * 应用路由常量定义
 * 
 * 定义应用中所有页面的路由路径常量
 * 使用静态常量确保路由路径的一致性和可维护性
 */

/// 应用路由常量类
///
/// 包含应用中所有页面的路由路径定义
/// 这些常量用于页面导航和路由配置
abstract class AppRoutes {
  /// 启动页路由
  /// 应用启动时显示的第一个页面
  static const String splash = '/splash';

  /// 登录页路由
  /// 用户登录页面
  static const String login = '/login';

  /// 注册页路由
  /// 用户注册页面
  static const String register = '/register';

  /// 底部导航页路由
  /// 包含底部导航栏的主页面
  static const String tabbar = '/tabbar';

  /// 首页路由
  /// 应用主页面
  static const String home = '/home';

  /// 消息页路由
  /// 消息列表页面
  static const String message = '/message';

  /// 个人中心页路由
  /// 用户个人信息页面
  static const String profile = '/profile';

  /// 个人中心页路由（备用）
  /// 用户个人信息页面
  static const String personalCenter = '/personal-center';

  /// 设置页路由
  /// 应用设置页面
  static const String settings = '/settings';
}
