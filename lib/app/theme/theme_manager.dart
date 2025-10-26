import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/storage/storage_manager.dart';
import '../core/utils/logger.dart';
import 'app_theme.dart';

/// GetX主题管理器类
///
/// 继承自GetxController，提供响应式主题管理
/// 符合GetX设计模式，支持依赖注入和状态管理
class ThemeManager extends GetxController {
  /// 单例实例获取
  static ThemeManager get to => Get.find();

  /// 存储管理器实例
  final StorageManager _storage = StorageManager();

  /// 当前主题模式（响应式）
  final Rx<ThemeMode> _themeMode = ThemeMode.system.obs;

  /// 当前主题模式
  ThemeMode get themeMode => _themeMode.value;

  /// 当前是否为浅色模式
  bool get isLightMode => _themeMode.value == ThemeMode.light;

  /// 当前是否为深色模式
  bool get isDarkMode => _themeMode.value == ThemeMode.dark;

  /// 当前是否为跟随系统模式
  bool get isSystemMode => _themeMode.value == ThemeMode.system;

  /// 当前主题数据
  ThemeData get currentTheme =>
      isLightMode ? AppTheme.lightTheme : AppTheme.darkTheme;

  /// 当前浅色主题
  ThemeData get lightTheme => AppTheme.lightTheme;

  /// 当前深色主题
  ThemeData get darkTheme => AppTheme.darkTheme;

  @override
  void onInit() {
    super.onInit();
    _loadThemeFromStorage();
    Logger.info('ThemeManager initialized');
  }

  /// 从存储中加载主题设置
  ///
  /// 在控制器初始化时调用，恢复用户之前的主题设置
  void _loadThemeFromStorage() {
    try {
      final savedTheme = _storage.themeMode;
      if (savedTheme != null) {
        _themeMode.value = savedTheme;
        Logger.info('Theme loaded from storage: $savedTheme');
      } else {
        _themeMode.value = ThemeMode.system;
        Logger.info('Using default theme: system');
      }
    } on Exception catch (e) {
      Logger.error('Failed to load theme from storage', tag: 'THEME', error: e);
      _themeMode.value = ThemeMode.system;
    }
  }

  /// 切换主题模式
  ///
  /// 支持浅色、深色、跟随系统三种模式
  /// 自动保存到本地存储，并通知UI更新
  ///
  /// @param mode 主题模式
  void changeThemeMode(ThemeMode mode) {
    try {
      _themeMode.value = mode;
      _storage.themeMode = mode;
      Get.changeThemeMode(mode);
      Logger.info('Theme changed to: $mode');
      update(); // 通知UI更新
    } on Exception catch (e) {
      Logger.error('Failed to change theme', tag: 'THEME', error: e);
    }
  }

  /// 切换到浅色模式
  void switchToLightMode() {
    changeThemeMode(ThemeMode.light);
  }

  /// 切换到深色模式
  void switchToDarkMode() {
    changeThemeMode(ThemeMode.dark);
  }

  /// 切换到跟随系统模式
  void switchToSystemMode() {
    changeThemeMode(ThemeMode.system);
  }

  /// 切换主题（浅色↔深色）
  ///
  /// 在浅色和深色模式之间切换
  /// 如果当前是跟随系统模式，则切换到浅色模式
  void toggleTheme() {
    if (isSystemMode || isLightMode) {
      switchToDarkMode();
    } else {
      switchToLightMode();
    }
  }

  /// 获取主题模式显示名称
  ///
  /// @return String 主题模式的中文名称
  String getThemeModeName() {
    switch (_themeMode.value) {
      case ThemeMode.light:
        return '浅色模式';
      case ThemeMode.dark:
        return '深色模式';
      case ThemeMode.system:
        return '跟随系统';
    }
  }

  /// 获取主题模式图标
  ///
  /// @return IconData 对应的图标
  IconData getThemeModeIcon() {
    switch (_themeMode.value) {
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.system:
        return Icons.brightness_auto;
    }
  }

  /// 重置主题设置
  ///
  /// 清除本地存储的主题设置，恢复默认值
  void resetTheme() {
    try {
      _storage.themeMode = null;
      _themeMode.value = ThemeMode.system;
      Get.changeThemeMode(ThemeMode.system);
      Logger.info('Theme reset to system default');
      update();
    } on Exception catch (e) {
      Logger.error('Failed to reset theme', tag: 'THEME', error: e);
    }
  }

  /// 获取主题统计信息
  ///
  /// @return Map&lt;String, dynamic&gt; 主题统计信息
  Map<String, dynamic> getThemeStats() => {
        'current_theme': _themeMode.value.toString(),
        'is_light': isLightMode,
        'is_dark': isDarkMode,
        'is_system': isSystemMode,
        'theme_name': getThemeModeName(),
      };
}
