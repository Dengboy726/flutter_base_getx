/// 错误处理器
///
/// 负责应用中的错误处理，包括：
/// - 全局错误捕获和处理
/// - 网络错误处理
/// - 业务逻辑错误处理
/// - 认证错误处理
/// - 用户友好的错误提示
library;

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../utils/logger.dart';

/// 错误处理器类
///
/// 采用单例模式，负责全局错误处理
class ErrorHandler {
  /// 工厂构造函数，返回单例实例
  factory ErrorHandler() => _instance;

  /// 私有构造函数，防止外部直接实例化
  ErrorHandler._internal();

  static final ErrorHandler _instance = ErrorHandler._internal();

  /// 全局错误处理
  static void handleError(
    Object error,
    StackTrace? stackTrace, {
    String? context,
  }) {
    Logger.error(
      'Error occurred${context != null ? ' in $context' : ''}',
      tag: 'ERROR_HANDLER',
      error: error,
      stackTrace: stackTrace,
    );

    // 根据错误类型进行分类处理
    if (error is NetworkException) {
      _handleNetworkError(error);
    } else if (error is BusinessException) {
      _handleBusinessError(error);
    } else if (error is AuthException) {
      _handleAuthError(error);
    } else {
      _handleUnknownError(error);
    }
  }

  /// 处理网络错误
  static void _handleNetworkError(NetworkException error) {
    String message;
    switch (error.type) {
      case NetworkErrorType.noInternet:
        message = 'network_no_internet'.tr;
        break;
      case NetworkErrorType.timeout:
        message = 'network_timeout'.tr;
        break;
      case NetworkErrorType.serverError:
        message = 'network_server_error'.tr;
        break;
      case NetworkErrorType.unknown:
        message = 'network_unknown_error'.tr;
        break;
    }

    _showErrorSnackbar(message, errorCode: error.code);
  }

  /// 处理业务错误
  static void _handleBusinessError(BusinessException error) {
    final message =
        error.message.isNotEmpty ? error.message : 'business_error_occurred'.tr;

    _showErrorSnackbar(message, errorCode: error.code);
  }

  /// 处理认证错误
  static void _handleAuthError(AuthException error) {
    String message;
    switch (error.type) {
      case AuthErrorType.tokenExpired:
        message = 'auth_token_expired'.tr;
        // 跳转到登录页
        Get.offAllNamed('/login');
        break;
      case AuthErrorType.invalidToken:
        message = 'auth_invalid_token'.tr;
        Get.offAllNamed('/login');
        break;
      case AuthErrorType.permissionDenied:
        message = 'auth_permission_denied'.tr;
        break;
      case AuthErrorType.unknown:
        message = 'auth_unknown_error'.tr;
        break;
    }

    _showErrorSnackbar(message, errorCode: error.code);
  }

  /// 处理未知错误
  static void _handleUnknownError(Object error) {
    _showErrorSnackbar('unknown_error_occurred'.tr);
  }

  /// 显示错误提示（使用Snackbar）
  static void _showErrorSnackbar(String message, {String? errorCode}) {
    // 检查是否有可用的context和Overlay
    EasyLoading.showError(
      errorCode != null ? '$message\n${'error_code'.tr}: $errorCode' : message,
    );
  }

  /// 显示网络错误提示
  static void showNetworkError() {
    _showErrorSnackbar('network_error_message'.tr);
  }

  /// 显示业务错误提示
  static void showBusinessError(String message) {
    _showErrorSnackbar(message);
  }
}

/// 网络异常类
///
/// 表示网络请求过程中发生的异常
class NetworkException implements Exception {
  /// 构造函数
  NetworkException({
    required this.type,
    required this.message,
    required this.code,
  });

  /// 网络错误类型
  final NetworkErrorType type;

  /// 错误消息
  final String message;

  /// 错误代码
  final String code;

  @override
  String toString() => 'NetworkException: $message';
}

/// 网络错误类型枚举
///
/// 定义网络请求可能出现的错误类型
enum NetworkErrorType {
  /// 无网络连接
  noInternet,

  /// 请求超时
  timeout,

  /// 服务器错误
  serverError,

  /// 未知错误
  unknown,
}

/// 业务异常类
///
/// 表示业务逻辑处理过程中发生的异常
class BusinessException implements Exception {
  /// 构造函数
  BusinessException({
    required this.message,
    required this.code,
  });

  /// 错误消息
  final String message;

  /// 错误代码
  final String code;

  @override
  String toString() => 'BusinessException: $message';
}

/// 认证异常类
///
/// 表示用户认证过程中发生的异常
class AuthException implements Exception {
  /// 构造函数
  AuthException({
    required this.type,
    required this.message,
    required this.code,
  });

  /// 认证错误类型
  final AuthErrorType type;

  /// 错误消息
  final String message;

  /// 错误代码
  final String code;

  @override
  String toString() => 'AuthException: $message';
}

/// 认证错误类型枚举
///
/// 定义用户认证过程中可能出现的错误类型
enum AuthErrorType {
  /// 令牌过期
  tokenExpired,

  /// 无效令牌
  invalidToken,

  /// 权限不足
  permissionDenied,

  /// 未知错误
  unknown,
}
