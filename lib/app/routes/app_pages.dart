import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/message/bindings/message_binding.dart';
import '../modules/message/views/message_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/register/bindings/register_binding.dart';
import '../modules/register/views/register_view.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/settings_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/tabbar/bindings/tabbar_binding.dart';
import '../modules/tabbar/views/tabbar_view.dart';
import 'app_routes.dart';

/// 应用路由页面配置类
///
/// 包含应用中所有页面的路由配置信息
/// 每个路由包含页面组件、绑定器和转场动画
abstract class AppPages {
  /// 私有构造函数，防止实例化
  AppPages._();

  /// 应用路由配置列表
  ///
  /// 定义了应用中所有页面的路由信息，包括：
  /// - 路由名称
  /// - 页面组件
  /// - 依赖注入绑定
  /// - 转场动画（可选）
  static final routes = [
    // 启动页路由配置
    GetPage(
      name: AppRoutes.splash, // 路由名称
      page: () => const SplashView(), // 页面组件
      binding: SplashBinding(), // 依赖注入绑定
    ),

    // 登录页路由配置
    GetPage(
      name: AppRoutes.login, // 路由名称
      page: () => const LoginView(), // 页面组件
      binding: LoginBinding(), // 依赖注入绑定
    ),

    // 注册页路由配置
    GetPage(
      name: AppRoutes.register, // 路由名称
      page: () => const RegisterView(), // 页面组件
      binding: RegisterBinding(), // 依赖注入绑定
    ),

    // 底部导航页路由配置
    GetPage(
      name: AppRoutes.tabbar, // 路由名称
      page: () => const TabbarView() , // 页面组件
      binding: TabBarBinding(), // 依赖注入绑定
    ),

    // 首页路由配置
    GetPage(
      name: AppRoutes.home, // 路由名称
      page: () => const HomeView(), // 页面组件
      binding: HomeBinding(), // 依赖注入绑定
    ),

    // 消息页路由配置
    GetPage(
      name: AppRoutes.message, // 路由名称
      page: () => const MessageView(), // 页面组件
      binding: MessageBinding(), // 依赖注入绑定
    ),

    // 个人中心页路由配置
    GetPage(
      name: AppRoutes.profile, // 路由名称
      page: () => const ProfileView(), // 页面组件
      binding: ProfileBinding(), // 依赖注入绑定
    ),

    // 设置页路由配置
    GetPage(
      name: AppRoutes.settings, // 路由名称
      page: () => const SettingsView(), // 页面组件
      binding: SettingsBinding(), // 依赖注入绑定
    ),
  ];
}
