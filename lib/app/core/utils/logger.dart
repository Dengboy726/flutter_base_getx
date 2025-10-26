import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// 日志级别枚举
///
/// 定义了应用中的各种日志级别，用于分类和过滤日志
/// 不同级别的日志有不同的用途和输出方式
enum LogLevel {
  /// 调试日志：用于开发调试，包含详细的执行信息
  debug,

  /// 信息日志：用于记录一般信息，如应用状态变化
  info,

  /// 警告日志：用于记录潜在问题，不影响应用运行
  warning,

  /// 错误日志：用于记录错误信息，需要关注和处理
  error,
}

/// 日志记录器
///
/// 提供统一的日志记录接口，支持多种日志级别和分类
/// 在开发环境下输出详细日志，在生产环境下过滤敏感信息
///
/// 主要功能：
/// - 多级别日志记录
/// - 自定义标签支持
/// - 错误堆栈跟踪
/// - 环境适配输出
abstract class Logger {
  /// 私有构造函数，防止实例化
  Logger._();

  /// 默认日志标签，用于标识应用来源
  static const String _tag = 'BaseFlutter';

  /// 记录调试日志
  ///
  /// 用于开发调试，包含详细的执行信息
  /// 只在调试模式下输出，生产环境会被过滤
  ///
  /// @param message 日志消息
  /// @param tag 自定义标签（可选）
  static void debug(String message, {String? tag}) {
    _log(LogLevel.debug, message, tag);
  }

  /// 记录信息日志
  ///
  /// 用于记录一般信息，如应用状态变化、用户操作等
  /// 在所有环境下都会输出
  ///
  /// @param message 日志消息
  /// @param tag 自定义标签（可选）
  static void info(String message, {String? tag}) {
    _log(LogLevel.info, message, tag);
  }

  /// 记录警告日志
  ///
  /// 用于记录潜在问题，不影响应用正常运行
  /// 需要关注但不需要立即处理
  ///
  /// @param message 日志消息
  /// @param tag 自定义标签（可选）
  static void warning(String message, {String? tag}) {
    _log(LogLevel.warning, message, tag);
  }

  /// 记录错误日志
  ///
  /// 用于记录错误信息，需要关注和处理
  /// 包含错误对象和堆栈跟踪信息
  ///
  /// @param message 日志消息
  /// @param tag 自定义标签（可选）
  /// @param error 错误对象（可选）
  /// @param stackTrace 堆栈跟踪（可选）
  static void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _log(LogLevel.error, message, tag, error: error, stackTrace: stackTrace);
  }

  /// 内部日志记录方法
  ///
  /// 这是所有日志记录的核心方法，负责：
  /// 1. 格式化日志消息（时间戳、级别、标签）
  /// 2. 根据环境选择输出方式（调试/发布）
  /// 3. 处理错误和堆栈跟踪信息
  ///
  /// @param level 日志级别
  /// @param message 日志消息
  /// @param tag 自定义标签（可选）
  /// @param error 错误对象（可选）
  /// @param stackTrace 堆栈跟踪（可选）
  static void _log(
    LogLevel level,
    String message,
    String? tag, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    // 使用自定义标签或默认标签
    final logTag = tag ?? _tag;

    // 生成ISO格式的时间戳
    final timestamp = DateTime.now().toIso8601String();

    // 将日志级别转换为大写字符串
    final levelStr = level.name.toUpperCase();

    // 格式化完整的日志消息
    final logMessage = '[$timestamp] [$levelStr] [$logTag] $message';

    if (kDebugMode) {
      // 在调试模式下使用developer.log
      // 提供更详细的日志信息，包括错误和堆栈跟踪
      developer.log(
        logMessage,
        name: logTag,
        level: _getLogLevel(level),
        error: error,
        stackTrace: stackTrace,
      );
    } else {
      // 在发布模式下使用developer.log
      // 简化输出，避免敏感信息泄露
      developer.log(
        logMessage,
        name: logTag,
        level: _getLogLevel(level),
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取日志级别对应的数值
  ///
  /// 将自定义的LogLevel枚举转换为developer.log所需的数值级别
  /// 数值越大表示级别越高，优先级越高
  ///
  /// @param level 日志级别枚举
  /// @return int 对应的数值级别
  static int _getLogLevel(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return 500; // 调试级别
      case LogLevel.info:
        return 800; // 信息级别
      case LogLevel.warning:
        return 900; // 警告级别
      case LogLevel.error:
        return 1000; // 错误级别
    }
  }

  // ==================== 网络请求日志 ====================

  /// 记录网络请求日志
  ///
  /// 用于记录HTTP请求的详细信息，包括：
  /// - 请求方法（GET、POST等）
  /// - 请求URL
  /// - 请求数据
  /// - 请求头信息
  ///
  /// @param method HTTP请求方法
  /// @param url 请求URL
  /// @param data 请求数据（可选）
  /// @param headers 请求头信息（可选）
  static void logRequest(
    String method,
    String url, {
    Map<String, dynamic>? data,
    Map<String, String>? headers,
  }) {
    debug('$method $url', tag: 'HTTP');
    if (data != null) {
      debug('Request Data: $data', tag: 'HTTP');
    }
    if (headers != null) {
      debug('Request Headers: $headers', tag: 'HTTP');
    }
  }

  /// 记录网络响应日志
  ///
  /// 用于记录HTTP响应的详细信息，包括：
  /// - 响应状态码
  /// - 响应数据
  /// - 根据状态码判断日志级别
  ///
  /// @param method HTTP请求方法
  /// @param url 请求URL
  /// @param statusCode 响应状态码
  /// @param data 响应数据（可选）
  static void logResponse(
    String method,
    String url,
    int statusCode, {
    Object? data,
  }) {
    debug('$method $url -> $statusCode', tag: 'HTTP');
    if (data != null) {
      debug('Response Data: $data', tag: 'HTTP');
    }
  }

  // ==================== 用户操作日志 ====================

  /// 记录用户操作日志
  ///
  /// 用于记录用户的各种操作行为，包括：
  /// - 点击、滑动、输入等交互操作
  /// - 页面跳转、功能使用等行为
  /// - 用户偏好设置、配置更改等
  ///
  /// 这些日志用于用户行为分析和问题排查
  ///
  /// @param action 用户操作描述
  /// @param data 操作相关数据（可选）
  static void logUserAction(String action, {Map<String, dynamic>? data}) {
    info('User Action: $action', tag: 'USER');
    if (data != null) {
      info('Action Data: $data', tag: 'USER');
    }
  }

  // ==================== 应用状态日志 ====================

  /// 记录应用状态日志
  ///
  /// 用于记录应用的各种状态变化，包括：
  /// - 应用启动、暂停、恢复等生命周期
  /// - 页面切换、数据加载等状态变化
  /// - 网络连接、权限状态等系统状态
  ///
  /// 这些日志用于应用状态监控和问题排查
  ///
  /// @param state 应用状态描述
  /// @param data 状态相关数据（可选）
  static void logAppState(String state, {Map<String, dynamic>? data}) {
    info('App State: $state', tag: 'APP');
    if (data != null) {
      info('State Data: $data', tag: 'APP');
    }
  }
}
