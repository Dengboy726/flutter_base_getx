import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../utils/logger.dart';

/// 存储管理器类
///
/// 采用单例模式，确保全局只有一个存储管理器实例
/// 负责管理应用的所有本地数据存储和读取操作
///
/// 主要功能：
/// - 用户认证数据管理
/// - 应用设置数据管理
/// - 缓存数据管理
/// - 数据安全存储
class StorageManager {
  /// 获取存储管理器单例实例
  ///
  /// 如果实例不存在，则创建一个新实例
  /// 如果实例已存在，则返回现有实例
  ///
  /// @return StorageManager 存储管理器实例
  factory StorageManager() {
    _instance ??= StorageManager._internal();
    return _instance!;
  }

  /// 私有构造函数
  /// 防止外部直接实例化，确保单例模式
  StorageManager._internal();

  /// 单例实例
  static StorageManager? _instance;

  /// GetStorage存储实例
  /// 用于实际的键值对存储操作
  late GetStorage _storage;

  // ==================== 存储键名常量 ====================

  /// 认证令牌存储键
  static const String _accessTokenKey = 'access_token';

  /// 刷新令牌存储键
  static const String _refreshToken = 'refresh_token';

  /// 用户信息存储键
  static const String _userInfoKey = 'user_info';

  /// 登录时间存储键
  static const String _loginTimeKey = 'login_time';

  /// 记住密码标识存储键
  static const String _rememberPasswordKey = 'remember_password';

  /// 保存的用户名存储键
  static const String _savedUsernameKey = 'saved_username';

  /// 保存的密码存储键
  static const String _savedPasswordKey = 'saved_password';

  /// 主题模式存储键
  static const String _themeModeKey = 'theme_mode';

  /// 语言代码存储键
  static const String _languageKey = 'language_code';

  /// 首次启动标识存储键
  static const String _isFirstLaunchKey = 'is_first_launch';

  /// 初始化存储管理器
  ///
  /// 初始化GetStorage存储引擎，准备进行数据存储操作
  /// 这个方法必须在应用启动时调用
  ///
  /// @return Future&lt;void&gt; 初始化完成
  Future<void> init() async {
    // 初始化GetStorage存储引擎
    await GetStorage.init();
    // 获取存储实例
    _storage = GetStorage();
    // 记录初始化成功日志
    Logger.info('存储管理器初始化完成');
  }

  // ==================== 认证相关方法 ====================

  /// 获取认证令牌
  ///
  /// 从本地存储中读取用户认证令牌
  /// 如果用户未登录，返回null
  ///
  /// @return String? 认证令牌，未登录时返回null
  String? get accessToken => _storage.read(_accessTokenKey);

  /// 设置认证令牌
  ///
  /// 保存用户认证令牌到本地存储
  /// @param token 认证令牌，为null时清除令牌
  set accessToken(String? token) {
    if (token != null) {
      // 保存认证令牌
      _storage.write(_accessTokenKey, token);
      Logger.info('认证令牌已保存');
    } else {
      // 清除认证令牌和登录时间
      _storage.remove(_accessTokenKey);
      Logger.info('认证令牌已移除');
    }
  }

  /// 获取刷新令牌
  ///
  /// 从本地存储中读取用户刷新令牌
  /// @return String? 刷新令牌，未登录时返回null
  String? get refreshToken => _storage.read(_refreshToken);

  /// 设置刷新令牌
  ///
  /// 保存用户刷新令牌到本地存储
  /// @param token 刷新令牌，为null时清除令牌
  set refreshToken(String? token) {
    if (token != null) {
      // 保存认证令牌
      _storage.write(_refreshToken, token);
      Logger.info('认证令牌已保存');
    } else {
      // 清除认证令牌和登录时间
      _storage.remove(_refreshToken);
      Logger.info('认证令牌已移除');
    }
  }

  /// 检查用户是否已登录
  ///
  /// 通过检查认证令牌是否存在来判断登录状态
  /// @return bool true表示已登录，false表示未登录
  bool get isLoggedIn => accessToken != null;

  /// 获取登录时间
  ///
  /// 从本地存储中读取用户登录时间
  /// 用于判断登录状态是否过期
  ///
  /// @return DateTime? 登录时间，未登录时返回null
  DateTime? get loginTime {
    final timestamp = _storage.read(_loginTimeKey);
    return timestamp != null
        ? DateTime.fromMillisecondsSinceEpoch(timestamp)
        : null;
  }

  /// 用户信息
  Map<String, dynamic>? get userInfo => _storage.read(_userInfoKey);

  /// 设置用户信息
  set userInfo(Map<String, dynamic>? info) {
    if (info != null) {
      _storage.write(_userInfoKey, info);
      Logger.info('User info saved: ${info.keys.join(', ')}');
    } else {
      _storage.remove(_userInfoKey);
      Logger.info('User info removed');
    }
  }

  /// 记住密码
  bool get rememberPassword => _storage.read(_rememberPasswordKey) ?? false;

  /// 设置记住密码
  set rememberPassword(bool remember) {
    _storage.write(_rememberPasswordKey, remember);
    Logger.info('Remember password set to: $remember');
  }

  /// 保存的用户名
  String? get savedUsername => _storage.read(_savedUsernameKey);

  /// 设置保存的用户名
  set savedUsername(String? username) {
    if (username != null) {
      _storage.write(_savedUsernameKey, username);
    } else {
      _storage.remove(_savedUsernameKey);
    }
  }

  /// 保存的密码
  String? get savedPassword => _storage.read(_savedPasswordKey);

  /// 设置保存的密码
  set savedPassword(String? password) {
    if (password != null) {
      _storage.write(_savedPasswordKey, password);
    } else {
      _storage.remove(_savedPasswordKey);
    }
  }

  /// 主题设置
  ThemeMode? get themeMode {
    final modeString = _storage.read(_themeModeKey);
    if (modeString != null) {
      return ThemeMode.values.firstWhere(
        (mode) => mode.toString() == modeString,
        orElse: () => ThemeMode.system,
      );
    }
    return null;
  }

  /// 设置主题模式
  set themeMode(ThemeMode? mode) {
    if (mode != null) {
      _storage.write(_themeModeKey, mode.toString());
      Logger.info('Theme mode set to: $mode');
    } else {
      _storage.remove(_themeModeKey);
      Logger.info('Theme mode removed');
    }
  }

  /// 语言设置
  String? get languageCode => _storage.read(_languageKey);

  /// 设置语言代码
  set languageCode(String? lang) {
    if (lang != null) {
      _storage.write(_languageKey, lang);
      Logger.info('Language set to: $lang');
    } else {
      _storage.remove(_languageKey);
      Logger.info('Language removed');
    }
  }

  /// 首次启动
  bool get isFirstLaunch => _storage.read(_isFirstLaunchKey) ?? true;

  /// 设置首次启动标识
  set isFirstLaunch(bool isFirst) {
    _storage.write(_isFirstLaunchKey, isFirst);
    Logger.info('First launch set to: $isFirst');
  }

  /// 检查登录状态是否有效
  bool isLoginValid() {
    if (!isLoggedIn) {
      Logger.info('No auth token found');
      return false;
    }

    final loginTime = this.loginTime;
    if (loginTime == null) {
      Logger.warning('Login time not found, clearing auth token');
      accessToken = null;
      return false;
    }

    // 检查登录是否过期（7天）
    final now = DateTime.now();
    final daysSinceLogin = now.difference(loginTime).inDays;

    if (daysSinceLogin > 7) {
      Logger.info(
        'Login expired after $daysSinceLogin days, clearing auth token',
      );
      accessToken = null;
      return false;
    }

    Logger.info('Login is valid, logged in $daysSinceLogin days ago');
    return true;
  }

  /// 清除所有数据
  Future<void> clearAll() async {
    await _storage.erase();
    Logger.info('All storage data cleared');
  }

  /// 清除用户相关数据
  void clearUserData() {
    accessToken = null;
    refreshToken = null;
    userInfo = null;
    Logger.info('User data cleared');
  }

  /// 清除登录相关数据
  void clearLoginData() {
    accessToken = null;
    refreshToken = null;
    savedUsername = null;
    savedPassword = null;
    rememberPassword = false;
    Logger.info('Login data cleared');
  }

  /// 获取存储统计信息
  Map<String, dynamic> getStorageInfo() => {
        'isLoggedIn': isLoggedIn,
        'hasUserInfo': userInfo != null,
        'rememberPassword': rememberPassword,
        'hasSavedCredentials': savedUsername != null,
        'themeMode': themeMode,
        'language': languageCode,
        'isFirstLaunch': isFirstLaunch,
        'loginTime': loginTime?.toIso8601String(),
      };
}
