import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/storage/storage_manager.dart';
import '../../core/utils/logger.dart';

/// 主题控制器类
///
/// 继承自GetxController，负责应用主题管理
class ThemeController extends GetxController {
  /// 获取主题控制器实例
  static ThemeController get to => Get.find();

  /// 存储管理器实例
  final StorageManager _storage = StorageManager();

  /// 当前主题模式（响应式）
  final Rx<ThemeMode> _themeMode = ThemeMode.system.obs;

  /// 获取当前主题模式
  ThemeMode get themeMode => _themeMode.value;

  @override
  void onInit() {
    super.onInit();
    _loadThemeFromStorage();
  }

  void _loadThemeFromStorage() {
    final savedTheme = _storage.themeMode;
    if (savedTheme != null) {
      _themeMode.value = savedTheme;
      Logger.info('Loaded theme from storage: $savedTheme');
    } else {
      _themeMode.value = ThemeMode.system;
      Logger.info('Using default theme: system');
    }
    // 立即应用主题
    Get.changeThemeMode(_themeMode.value);
    update();
  }

  /// 切换主题模式
  ///
  /// @param mode 主题模式
  void changeThemeMode(ThemeMode mode) {
    _themeMode.value = mode;
    _storage.themeMode = mode;
    Get.changeThemeMode(mode);
    Logger.info('Theme changed to: $mode');
    update();
  }

  /// 是否为浅色模式
  bool get isLightMode => _themeMode.value == ThemeMode.light;

  /// 是否为深色模式
  bool get isDarkMode => _themeMode.value == ThemeMode.dark;

  /// 是否为跟随系统模式
  bool get isSystemMode => _themeMode.value == ThemeMode.system;
}
