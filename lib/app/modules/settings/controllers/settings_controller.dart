import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/logger.dart';
import '../../../data/controllers/language_controller.dart';
import '../../../data/controllers/theme_controller.dart';

/// * 设置控制器类
/// *
/// * 继承自GetxController，负责应用设置功能的业务逻辑管理
/// * 包括主题切换、语言设置、用户偏好等
/// *
/// * 主要功能：
/// * - 主题切换
/// * - 语言切换
/// * - 设置选项管理
/// * - 用户偏好保存
/// * - 设置状态同步
class SettingsController extends GetxController {
  /// 主题控制器实例
  /// 用于管理应用主题切换
  final ThemeController _themeController = Get.find<ThemeController>();

  /// 语言控制器实例
  /// 用于管理应用语言切换
  final LanguageController _languageController = Get.find<LanguageController>();

  // ==================== 当前设置状态 ====================

  /// 当前主题模式
  /// 获取当前应用的主题模式
  ThemeMode get currentThemeMode => _themeController.themeMode;

  /// 当前语言
  /// 获取当前应用的语言设置
  Locale get currentLocale => _languageController.locale;

  // ==================== 主题选项 ====================

  /// 主题选项列表
  /// 包含所有可用的主题模式选项
  final List<Map<String, dynamic>> themeOptions = [
    {
      'mode': ThemeMode.light, // 浅色主题
      'name': 'light_theme', // 主题名称（翻译键）
      'icon': Icons.light_mode, // 主题图标
    },
    {
      'mode': ThemeMode.dark, // 深色主题
      'name': 'dark_theme', // 主题名称（翻译键）
      'icon': Icons.dark_mode, // 主题图标
    },
    {
      'mode': ThemeMode.system, // 跟随系统主题
      'name': 'system_theme', // 主题名称（翻译键）
      'icon': Icons.brightness_auto, // 主题图标
    },
  ];

  // ==================== 语言选项 ====================

  /// 语言选项列表
  /// 包含所有可用的语言选项
  final List<Map<String, dynamic>> languageOptions = [
    {
      'code': 'zh_CN', // 语言代码
      'name': '中文', // 语言名称
      'flag': '🇨🇳', // 语言国旗
    },
    {
      'code': 'en_US', // 语言代码
      'name': 'English', // 语言名称
      'flag': '🇺🇸', // 语言国旗
    },
  ];

  @override
  void onInit() {
    super.onInit();
    Logger.info('Settings controller initialized');
    Logger.info('Current theme: $currentThemeMode');
    Logger.info('Current language: ${currentLocale.languageCode}');
  }

  /// 切换主题
  void changeTheme(ThemeMode mode) {
    _themeController.changeThemeMode(
      mode,
    );
    Logger.logUserAction(
      'theme_changed',
      data: {
        'theme': mode.toString(),
      },
    );

    Get.snackbar(
      'theme_changed'.tr,
      'theme_changed_to'.tr.replaceAll('{theme}', mode.toString()),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Get.theme.primaryColor,
      colorText: Colors.white,
    );
  }

  /// 切换语言
  void changeLanguage(String languageCode) {
    _languageController.changeLanguage(
      languageCode,
    );
    Logger.logUserAction(
      'language_changed',
      data: {
        'language': languageCode,
      },
    );

    Get.snackbar(
      'language_changed'.tr,
      'language_changed_to'.tr.replaceAll('{language}', languageCode),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Get.theme.primaryColor,
      colorText: Colors.white,
    );
  }

  /// 获取主题名称
  String getThemeName(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light_theme'.tr;
      case ThemeMode.dark:
        return 'dark_theme'.tr;
      case ThemeMode.system:
        return 'system_theme'.tr;
    }
  }

  /// 获取语言名称
  String getLanguageName(String languageCode) {
    final option = languageOptions.firstWhere(
      (option) => option['code'] == languageCode,
      orElse: () => {'name': languageCode},
    );
    return option['name'];
  }

  /// 检查是否为当前主题
  bool isCurrentTheme(ThemeMode mode) => currentThemeMode == mode;

  /// 检查是否为当前语言
  bool isCurrentLanguage(String languageCode) =>
      currentLocale.languageCode == languageCode.split('_')[0];
}
