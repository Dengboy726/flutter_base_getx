import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../core/utils/logger.dart';

/// 应用翻译类
///
/// 继承自GetX的Translations类，提供国际化翻译功能
/// 支持多语言切换和动态翻译加载
class AppTranslations extends Translations {
  /// 翻译数据存储
  /// 键为语言代码，值为翻译键值对
  static Map<String, Map<String, String>> _translations = {};

  /// 获取翻译键值对
  ///
  /// 返回当前加载的所有翻译数据
  /// 供GetX框架使用
  @override
  Map<String, Map<String, String>> get keys => _translations;

  /// 初始化翻译数据
  ///
  /// 从assets目录加载翻译JSON文件
  /// 支持中文和英文两种语言
  ///
  /// 加载流程：
  /// 1. 从assets/languages/目录加载JSON文件
  /// 2. 解析JSON数据为Map结构
  /// 3. 转换为GetX所需的格式
  /// 4. 存储到内存中供后续使用
  ///
  /// 如果加载失败，会使用默认翻译数据
  ///
  /// @return Future&lt;void&gt; 初始化完成
  static Future<void> init() async {
    try {
      // 加载中文翻译文件
      final zhData = await rootBundle.loadString('assets/languages/zh_CN.json');
      final zhMap = json.decode(zhData) as Map<String, dynamic>;
      _translations['zh_CN'] = zhMap.map(
        (key, value) => MapEntry(key, value.toString()),
      );

      // 加载英文翻译文件
      final enData = await rootBundle.loadString('assets/languages/en_US.json');
      final enMap = json.decode(enData) as Map<String, dynamic>;
      _translations['en_US'] = enMap.map(
        (key, value) => MapEntry(key, value.toString()),
      );

      // 记录翻译加载成功
      Logger.info('翻译数据加载成功: ${_translations.keys}');
    } on Exception catch (e) {
      // 记录翻译加载失败
      Logger.error('翻译数据加载失败: $e');
      // 如果加载失败，使用默认翻译
      _loadDefaultTranslations();
    }
  }

  /// 加载默认翻译数据
  ///
  /// 当从JSON文件加载翻译失败时，使用此方法加载默认翻译
  /// 确保应用在任何情况下都能正常显示文本
  ///
  /// 包含基本的翻译键值对：
  /// - 应用名称
  /// - 常用按钮文本
  /// - 状态提示文本
  /// - 错误信息文本
  ///
  /// 注意：这只是备用方案，完整的翻译数据应该从JSON文件加载
  static void _loadDefaultTranslations() {
    _translations = {
      'zh_CN': {
        'app_name': 'Base Flutter', // 应用名称
        'confirm': '确认', // 确认按钮
        'cancel': '取消', // 取消按钮
        'save': '保存', // 保存按钮
        'loading': '加载中...', // 加载状态
        'success': '成功', // 成功状态
        'error': '错误', // 错误状态
      },
      'en_US': {
        'app_name': 'Base Flutter', // 应用名称
        'confirm': 'Confirm', // 确认按钮
        'cancel': 'Cancel', // 取消按钮
        'save': 'Save', // 保存按钮
        'loading': 'Loading...', // 加载状态
        'success': 'Success', // 成功状态
        'error': 'Error', // 错误状态
      },
    };
  }
}
