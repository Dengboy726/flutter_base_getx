// Flutter应用主入口文件
//
// 应用启动入口，负责：
// - 初始化所有功能模块
// - 配置应用主题和国际化
// - 设置全局错误处理
// - 启动主应用界面

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:timezone/data/latest_all.dart' as tz;

// 功能模块导入
import 'app/core/cache/cache_manager.dart'; // 缓存管理
import 'app/core/database/database_helper.dart'; // 数据库
import 'app/core/deeplink/deeplink_service.dart'; // 深度链接
import 'app/core/error/error_handler.dart'; // 错误处理
import 'app/core/network/api_service.dart'; // API服务

import 'app/core/network/dio_client.dart';
import 'app/core/network/network_monitor.dart'; // 网络监控
import 'app/core/notification/notification_service.dart'; // 推送通知
import 'app/core/performance/performance_monitor.dart'; // 性能监控
import 'app/core/security/security_manager.dart'; // 安全管理
import 'app/core/storage/storage_manager.dart'; // 存储管理
import 'app/core/utils/logger.dart'; // 日志系统
import 'app/data/controllers/language_controller.dart';
import 'app/data/controllers/theme_controller.dart';
import 'app/data/servises/auth_api.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/theme/theme_manager.dart';
import 'app/translations/app_translations.dart';

// Firebase相关导入已移除

// 应用程序主入口函数
//
// 这是Flutter应用的启动函数，按以下顺序执行：
// 1. 确保Flutter绑定初始化完成
// 2. 初始化本地存储系统
// 3. 初始化所有功能模块
// 4. 配置系统UI样式
// 5. 启动主应用
//
// 注意：所有异步初始化操作都在这里完成，
// 确保应用启动时所有功能模块都已准备就绪
void main() async {
  // 确保Flutter框架绑定初始化完成
  // 这是使用任何Flutter服务前的必要步骤
  WidgetsFlutterBinding.ensureInitialized();

  // 初始化时区数据
  // 用于本地通知的定时功能
  tz.initializeTimeZones();

  // 初始化GetStorage本地存储系统
  // GetStorage是一个轻量级的键值存储库，用于保存用户数据
  await GetStorage.init();

  // 最小化初始化
  await _initializeMinimal();

  // 预注册API服务（懒加载，但提前注册）
  Logger.info('正在预注册API服务（懒加载模式）...');
  Get
    ..lazyPut<ApiService>(ApiService.new)
    ..lazyPut<AuthApiService>(AuthApiService.new)
    ..lazyPut<DioClient>(DioClient.new)
    ..lazyPut<StorageManager>(StorageManager.new);
  Logger.info('API服务预注册完成');

  // 记录应用初始化完成日志
  Logger.info('企业级应用初始化完成');

  // 设置系统UI样式
  // 配置状态栏和导航栏的外观，提供更好的用户体验
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // 透明状态栏
      statusBarIconBrightness: Brightness.dark, // 深色状态栏图标
      systemNavigationBarColor: Colors.white, // 白色导航栏
      systemNavigationBarIconBrightness: Brightness.dark, // 深色导航栏图标
    ),
  );

  // 启动主应用
  runApp(const MyApp());
}

/// 主应用组件
///
/// 这是整个Flutter应用的根组件，负责：
/// 1. 配置屏幕适配（ScreenUtil）
/// 2. 设置应用主题（浅色/深色/跟随系统）
/// 3. 配置国际化（多语言支持）
/// 4. 设置路由系统（页面导航）
/// 5. 配置页面转场动画
///
/// 使用GetX框架进行状态管理和路由管理
class MyApp extends StatelessWidget {
  /// 构造函数
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => ScreenUtilInit(
        designSize: const Size(375, 812), // 设计稿尺寸（iPhone X尺寸）
        minTextAdapt: true, // 最小文本适配
        splitScreenMode: true, // 分屏模式支持
        builder: (context, child) {
          // 获取主题管理器实例
          final themeManager = Get.find<ThemeManager>();
          final languageController = Get.find<LanguageController>();

          // 主应用配置
          return GetMaterialApp(
            title: 'Base Flutter', // 应用名称
            debugShowCheckedModeBanner: false, // 隐藏调试横幅
            theme: themeManager.lightTheme, // 浅色主题
            darkTheme: themeManager.darkTheme, // 深色主题
            themeMode: themeManager.themeMode, // 当前主题模式
            initialRoute: AppRoutes.splash, // 初始路由（启动页）
            getPages: AppPages.routes, // 路由配置
            translations: AppTranslations(), // 国际化翻译
            locale: languageController.locale, // 当前语言
            fallbackLocale: const Locale('zh', 'CN'), // 默认语言（中文）
            defaultTransition: Transition.cupertino, // 默认转场动画（iOS风格）
            transitionDuration: const Duration(milliseconds: 300), // 转场动画时长
            builder: EasyLoading.init(), // 初始化 EasyLoading
          );
        },
      );
}

/// 延迟初始化可选功能（按需初始化）
///
/// 使用懒加载策略，只有在真正需要使用时才初始化服务：
///
/// 1. CacheManager - 缓存管理
///    - 使用场景：数据缓存、离线存储
///    - 初始化时机：首次调用缓存功能时
///
/// 2. SecurityManager - 安全管理
///    - 使用场景：数据加密、安全验证
///    - 初始化时机：首次进行安全操作时
///
/// 3. NetworkMonitor - 网络监控
///    - 使用场景：网络状态检测、连接监控
///    - 初始化时机：首次检查网络状态时
///
/// 4. PerformanceMonitor - 性能监控
///    - 使用场景：性能统计、性能分析
///    - 初始化时机：首次记录性能数据时
///
/// 5. DatabaseHelper - 数据库
///    - 使用场景：本地数据存储、数据查询
///    - 初始化时机：首次访问数据库时
///
/// 6. NotificationService - 推送通知
///    - 使用场景：消息推送、通知管理
///    - 初始化时机：首次发送通知时
///
/// 7. DeeplinkService - 深度链接
///    - 使用场景：应用间跳转、深度链接处理
///    - 初始化时机：首次处理深度链接时

// 最小化初始化（超轻量级启动）
//
// 只初始化启动页必需的最基础功能
Future<void> _initializeMinimal() async {
  try {
    // 只初始化绝对必需的功能
    await StorageManager().init();
    await AppTranslations.init();

    // // 配置 EasyLoading
    // _configureEasyLoading();

    // 基础控制器
    Get
      ..put(ThemeManager())
      ..put(ThemeController())
      ..put(LanguageController());

    // 错误处理 - 延迟设置，确保MaterialApp已初始化
    Future.delayed(const Duration(milliseconds: 500), () {
      FlutterError.onError = (details) {
        ErrorHandler.handleError(
          details.exception,
          details.stack,
          context: details.exception.toString(),
        );
      };
    });

    Logger.info('最小化初始化完成');

    // 延迟初始化其他功能
    Future.delayed(const Duration(seconds: 10), _initializeOptionalFeatures);
  } on Exception catch (e) {
    Logger.error('最小化初始化失败', error: e);
  }
}

Future<void> _initializeOptionalFeatures() async {
  try {
    Logger.info('正在设置可选功能的懒加载初始化...');

    // 使用懒加载方式注册服务，只有在真正使用时才会初始化
    Get
      ..lazyPut<CacheManager>(CacheManager.new)
      ..lazyPut<SecurityManager>(SecurityManager.new)
      ..lazyPut<NetworkMonitor>(NetworkMonitor.new)
      ..lazyPut<PerformanceMonitor>(PerformanceMonitor.new)
      ..lazyPut<DatabaseHelper>(DatabaseHelper.new)
      ..lazyPut<NotificationService>(NotificationService.new)
      ..lazyPut<DeeplinkService>(DeeplinkService.new);

    Logger.info('懒加载初始化设置完成');
  } on Exception catch (e) {
    Logger.error('懒加载初始化设置失败', error: e);
  }
}

/// 配置 EasyLoading 全局加载和错误提示
void _configureEasyLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.dark
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..backgroundColor = Colors.black87
    ..indicatorColor = Colors.white
    ..textColor = Colors.white
    ..maskColor = Colors.black.withOpacity(0.5)
    ..userInteractions = true
    ..dismissOnTap = false;
}
