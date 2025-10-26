import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/storage/storage_manager.dart';
import '../../../core/utils/logger.dart';
import '../../../routes/app_routes.dart';
import '../../../data/controllers/language_controller.dart';
import '../../../data/controllers/theme_controller.dart';

/// * 个人中心控制器类
/// *
/// * 继承自GetxController，负责用户个人中心功能的业务逻辑管理
/// * 包括用户信息展示、设置管理、主题切换等
/// *
/// * 主要功能：
/// * - 用户信息展示
/// * - 个人设置管理
/// * - 主题切换
/// * - 语言切换
/// * - 用户登出
class ProfileController extends GetxController {
  /// 存储管理器实例
  /// 用于保存和读取用户信息
  final StorageManager _storage = StorageManager();

  // ==================== 用户信息 ====================

  /// 用户名
  /// 显示用户的用户名
  final RxString username = ''.obs;

  /// 邮箱
  /// 显示用户的邮箱地址
  final RxString email = ''.obs;

  /// 头像
  /// 显示用户的头像URL
  final RxString avatar = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserInfo();
  }

  /// 加载用户信息
  void _loadUserInfo() {
    // 从存储中加载用户信息
    final userInfo = _storage.userInfo;
    if (userInfo != null) {
      username.value = userInfo['username'] ?? 'User';
      email.value = userInfo['email'] ?? 'user@example.com';
      avatar.value = userInfo['avatar'] ?? '';
    } else {
      username.value = 'User';
      email.value = 'user@example.com';
      avatar.value = '';
    }

    Logger.info('User info loaded', tag: 'PROFILE');
  }

  /// 跳转到个人中心
  void goToPersonalCenter() {
    Get.toNamed(
      AppRoutes.personalCenter,
    );
  }

  /// 跳转到设置页面
  void goToSettings() {
    Get.toNamed(
      AppRoutes.settings,
    );
  }

  /// 跳转到语言设置
  void goToLanguageSettings() {
    _showLanguageDialog();
  }

  /// 跳转到主题设置
  void goToThemeSettings() {
    _showThemeDialog();
  }

  /// 跳转到关于页面
  void goToAbout() {
    Get.snackbar(
      'info'.tr,
      'about_coming_soon'.tr,
      snackPosition: SnackPosition.TOP,
    );
  }

  /// 用户登出
  void logout() {
    Get.dialog(
      AlertDialog(
        title: Text('confirm'.tr),
        content: Text('profile_logout_confirm'.tr),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: Text('cancel'.tr),
          ),
          TextButton(
            onPressed: () {
              Logger.logUserAction(
                'logout',
                data: {
                  'username': username.value,
                },
              );

              // 清除用户数据
              _storage.clearUserData();

              Get.offAllNamed(
                AppRoutes.login,
              );
            },
            child: Text('confirm'.tr),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    final languageController = Get.find<LanguageController>();

    Get.dialog(
      AlertDialog(
        title: Text('language_title'.tr),
        content: StatefulBuilder(
          builder: (context, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: Text('language_chinese'.tr),
                value: 'zh',
                groupValue: languageController.locale.languageCode,
                onChanged: (value) {
                  if (value != null) {
                    languageController.changeLanguage(
                      value,
                    );
                    Get.back();
                  }
                },
              ),
              RadioListTile<String>(
                title: Text('language_english'.tr),
                value: 'en',
                groupValue: languageController.locale.languageCode,
                onChanged: (value) {
                  if (value != null) {
                    languageController.changeLanguage(
                      value,
                    );
                    Get.back();
                  }
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: Text('cancel'.tr),
          ),
        ],
      ),
    );
  }

  void _showThemeDialog() {
    final themeController = Get.find<ThemeController>();

    Get.dialog(
      AlertDialog(
        title: Text('theme_title'.tr),
        content: Obx(() => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<ThemeMode>(
                  title: Text('theme_light'.tr),
                  value: ThemeMode.light,
                  groupValue: themeController.themeMode,
                  onChanged: (value) {
                    if (value != null) {
                      themeController.changeThemeMode(value);
                      Get.back();
                    }
                  },
                ),
                RadioListTile<ThemeMode>(
                  title: Text('theme_dark'.tr),
                  value: ThemeMode.dark,
                  groupValue: themeController.themeMode,
                  onChanged: (value) {
                    if (value != null) {
                      themeController.changeThemeMode(value);
                      Get.back();
                    }
                  },
                ),
                RadioListTile<ThemeMode>(
                  title: Text('theme_system'.tr),
                  value: ThemeMode.system,
                  groupValue: themeController.themeMode,
                  onChanged: (value) {
                    if (value != null) {
                      themeController.changeThemeMode(value);
                      Get.back();
                    }
                  },
                ),
              ],
            )),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: Text('cancel'.tr),
          ),
        ],
      ),
    );
  }

  /// 跳转到安全设置页面
  void goToSecurity() {
    Logger.logUserAction('navigate_to_security');
    Get.snackbar(
      'Security',
      'Security settings coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// 跳转到帮助页面
  void goToHelp() {
    Logger.logUserAction('navigate_to_help');
    Get.snackbar(
      'Help & Support',
      'Help center coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// 跳转到通知设置页面
  void goToNotifications() {
    Logger.logUserAction('navigate_to_notifications');
    Get.snackbar(
      'Notifications',
      'Notification settings coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
