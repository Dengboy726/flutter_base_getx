import 'dart:async';
import 'package:dio/dio.dart' as dio;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../data/servises/auth_api.dart';
import '../../routes/app_routes.dart';
import '../storage/storage_manager.dart';
import 'dio_client.dart';

/// Dio 响应拦截器
///
/// 负责处理网络响应，包括：
/// - Token 过期检测和自动刷新
/// - 并发请求的 token 刷新队列管理
/// - 强制登出处理
/// - 网络错误统一处理和用户提示
/// - 请求重试机制
class DioInterceptor {
  /// 存储管理器，用于获取和设置 token
  final StorageManager _storage = StorageManager();

  /// 是否正在刷新 token 的标志
  bool _isRefreshing = false;

  /// token 刷新等待队列，用于处理并发请求
  final List<Completer<void>> _refreshQueue = [];

  /// 设置响应拦截器
  ///
  /// [dioInstance] Dio 实例
  void setupResponseInterceptor(dio.Dio dioInstance) {
    dioInstance.interceptors.add(
      dio.InterceptorsWrapper(
        onResponse: (response, handler) {
          handler.next(response);
        },
        onError: (error, handler) async {
          if (_isTokenExpired(error)) {
            final newResponse = await _handleTokenRefresh(error);
            if (newResponse != null) {
              return handler.resolve(newResponse);
            }
          }

          _handleResponseError(error);
          handler.next(error);
        },
      ),
    );
  }

  /// 检查是否为 token 过期错误
  ///
  /// [error] Dio 异常对象
  /// 返回 true 表示 token 过期
  bool _isTokenExpired(dio.DioException error) =>
      error.response?.statusCode == 401;

  /// 处理 token 刷新
  ///
  /// [error] 原始请求错误
  /// 返回重试后的响应或 null
  Future<dio.Response?> _handleTokenRefresh(dio.DioException error) async {
    final dioInstance = Get.find<DioClient>().dioInstance;

    // 如果正在刷新 token，将请求加入等待队列
    if (_isRefreshing) {
      final completer = Completer<void>();
      _refreshQueue.add(completer);
      await completer.future;

      // 刷新完成后，重试原始请求
      return dioInstance.fetch(error.requestOptions);
    }

    // 开始刷新 token
    _isRefreshing = true;

    try {
      // 获取 refresh token
      final refreshToken = _storage.refreshToken;
      if (refreshToken == null || refreshToken.isEmpty) {
        return _forceLogout();
      }

      // 调用刷新 token API
      final authApi = Get.find<AuthApiService>();
      final result = await authApi.refreshToken(refreshToken);

      // 检查刷新结果
      if (result['code'] == 0) {
        // 刷新成功，更新存储的 token
        _storage.accessToken = result['data']['access_token'];
        _storage.refreshToken = result['data']['refresh_token'];

        // 通知等待队列中的所有请求
        for (final c in _refreshQueue) {
          c.complete();
        }
        _refreshQueue.clear();

        // 重试原始请求
        return dioInstance.fetch(error.requestOptions);
      } else {
        return _forceLogout();
      }
    } catch (e) {
      return _forceLogout();
    } finally {
      _isRefreshing = false;
    }
  }

  /// 强制登出
  ///
  /// 清除所有存储数据并跳转到登录页
  /// 返回 null 表示登出成功
  dio.Response? _forceLogout() {
    _storage.clearAll();
    Get.offAllNamed(AppRoutes.login);
    return null;
  }

  /// 处理响应错误
  ///
  /// [error] Dio 异常对象
  void _handleResponseError(dio.DioException error) {
    var errorMessage = '未知错误';

    // 添加调试日志
    print(
        '🔍 DioInterceptor: 处理错误 - 类型: ${error.type}, 状态码: ${error.response?.statusCode}');

    // 根据错误类型设置不同的错误信息
    switch (error.type) {
      case dio.DioExceptionType.connectionTimeout:
        errorMessage = '连接超时，请检查网络连接';
        break;
      case dio.DioExceptionType.sendTimeout:
        errorMessage = '发送超时，请重试';
        break;
      case dio.DioExceptionType.receiveTimeout:
        errorMessage = '接收超时，请重试';
        break;
      case dio.DioExceptionType.badResponse:
        errorMessage = _getHttpErrorMessage(error.response?.statusCode);
        print(
            '🔍 DioInterceptor: badResponse 错误 - 状态码: ${error.response?.statusCode}, 错误信息: $errorMessage');
        break;
      case dio.DioExceptionType.cancel:
        errorMessage = '请求已取消';
        break;
      case dio.DioExceptionType.connectionError:
        errorMessage = '网络连接错误，请检查网络';
        break;
      case dio.DioExceptionType.unknown:
        errorMessage = error.message ?? '未知网络错误';
        break;
      case dio.DioExceptionType.badCertificate:
        errorMessage = '证书验证失败';
        break;
    }

    print('🔍 DioInterceptor: 最终错误信息: $errorMessage');

    // 显示错误提示
    _showErrorSnackbar(errorMessage);
  }

  /// 获取 HTTP 状态码对应的错误信息
  ///
  /// [statusCode] HTTP 状态码
  /// 返回对应的错误信息
  String _getHttpErrorMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return '请求参数错误';
      case 401:
        return '未授权，请重新登录';
      case 403:
        return '禁止访问';
      case 404:
        return '请求的资源不存在';
      case 405:
        return '请求方法不被允许';
      case 408:
        return '请求超时';
      case 409:
        return '请求冲突';
      case 422:
        return '请求参数验证失败';
      case 429:
        return '请求过于频繁，请稍后再试';
      case 500:
        return '服务器内部错误';
      case 502:
        return '网关错误';
      case 503:
        return '服务不可用';
      case 504:
        return '网关超时';
      default:
        return '网络请求失败 (${statusCode ?? '未知'})';
    }
  }

  /// 显示错误提示
  ///
  /// [message] 错误信息
  void _showErrorSnackbar(String message) {
    print('🔍 DioInterceptor: 显示错误提示: $message');
    EasyLoading.showError(message);
  }

  /// 清除刷新队列
  ///
  /// 在登出时调用，清除所有等待的请求
  void clearRefreshQueue() {
    for (final c in _refreshQueue) {
      if (!c.isCompleted) {
        c.completeError('用户已登出');
      }
    }
    _refreshQueue.clear();
    _isRefreshing = false;
  }

  /// 添加请求重试拦截器
  ///
  /// [dioInstance] Dio 实例
  /// [maxRetries] 最大重试次数
  /// [retryDelay] 重试延迟时间
  void addRetryInterceptor(
    dio.Dio dioInstance, {
    int maxRetries = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) {
    dioInstance.interceptors.add(
      dio.InterceptorsWrapper(
        onError: (error, handler) async {
          if (error.requestOptions.extra['retryCount'] == null) {
            error.requestOptions.extra['retryCount'] = 0;
          }

          final retryCount = error.requestOptions.extra['retryCount'] as int;

          if (retryCount < maxRetries && _shouldRetry(error)) {
            error.requestOptions.extra['retryCount'] = retryCount + 1;

            await Future.delayed(retryDelay);

            try {
              final response = await dioInstance.fetch(error.requestOptions);
              return handler.resolve(response);
            } catch (e) {
              return handler.next(error);
            }
          }

          handler.next(error);
        },
      ),
    );
  }

  /// 判断是否应该重试请求
  ///
  /// [error] Dio 异常对象
  /// 返回 true 表示应该重试
  bool _shouldRetry(dio.DioException error) {
    // 网络连接错误、超时错误、服务器错误等可以重试
    switch (error.type) {
      case dio.DioExceptionType.connectionTimeout:
      case dio.DioExceptionType.sendTimeout:
      case dio.DioExceptionType.receiveTimeout:
      case dio.DioExceptionType.connectionError:
        return true;
      case dio.DioExceptionType.badResponse:
        // 5xx 服务器错误可以重试
        final statusCode = error.response?.statusCode;
        return statusCode != null && statusCode >= 500 && statusCode < 600;
      default:
        return false;
    }
  }

  /// 添加请求日志拦截器
  ///
  /// [dioInstance] Dio 实例
  void addLoggingInterceptor(dio.Dio dioInstance) {
    dioInstance.interceptors.add(
      dio.InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.next(options);
        },
        onResponse: (response, handler) {
          handler.next(response);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
  }
}
