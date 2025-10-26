import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/storage/storage_manager.dart';
import '../../core/utils/logger.dart';

/// 语言控制器类
///
/// 继承自GetxController，负责应用语言管理
class LanguageController extends GetxController {
  /// 获取语言控制器实例
  static LanguageController get to => Get.find();

  /// 存储管理器实例
  final StorageManager _storage = StorageManager();

  /// 当前语言环境
  late Locale _locale;

  /// 获取当前语言环境
  Locale get locale => _locale;

  /// 是否为中文 - 响应式变量
  final RxBool isChinese = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadLanguageFromStorage();
  }

  void _loadLanguageFromStorage() {
    final savedLanguage = _storage.languageCode;
    if (savedLanguage != null && savedLanguage.isNotEmpty) {
      // 解析语言代码，支持 "zh_CN" 格式
      if (savedLanguage.contains('_')) {
        final parts = savedLanguage.split('_');
        _locale = Locale(parts[0], parts[1]);
      } else {
        _locale = Locale(savedLanguage);
      }
      Logger.info('Loaded language from storage: $savedLanguage');
    } else {
      _locale = const Locale('zh', 'CN');
      Logger.info('Using default language: zh_CN');
    }
    isChinese.value = _locale.languageCode == 'zh';
    Get.updateLocale(_locale);
    update();
  }

  /// 切换语言
  ///
  /// @param languageCode 语言代码，支持 "zh_CN" 格式
  void changeLanguage(String languageCode) {
    // 支持 "zh_CN" 格式
    if (languageCode.contains('_')) {
      final parts = languageCode.split('_');
      _locale = Locale(parts[0], parts[1]);
    } else {
      _locale = Locale(languageCode);
    }
    isChinese.value = _locale.languageCode == 'zh';
    _storage.languageCode = languageCode;
    Get.updateLocale(_locale);
    Logger.info('Language changed to: $languageCode');
    update();
  }

  /// 是否为英文
  bool get isEnglish => _locale.languageCode == 'en';
}
