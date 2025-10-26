import 'package:dio/dio.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart' hide Response;

import '../constants/api_constants.dart';
import '../storage/storage_manager.dart';
import '../utils/logger.dart';
import 'dio_interceptor.dart';
import 'network_test.dart';

/// Dio 客户端配置类
///
/// 负责初始化 Dio 实例并配置基础设置，包括：
/// - 基础 URL 和超时配置
/// - 请求拦截器（请求日志、认证头、防缓存时间戳）
/// - 响应拦截器（响应日志、错误日志、token 刷新、错误处理）
/// - 全局请求头设置
/// - 完整的网络日志打印（请求和响应详细信息，包含耗时统计）
class DioClient extends GetxService {
  /// Dio 实例，用于执行所有网络请求
  late Dio dioInstance;

  /// 存储管理器，用于获取和设置 token
  final StorageManager storage = StorageManager();

  @override
  void onInit() {
    super.onInit();
    _initializeDio();
    Logger.info('DioClient 初始化完成');
  }

  /// 初始化 Dio 实例
  void _initializeDio() {
    // 创建 Dio 实例并设置基础配置
    dioInstance = Dio(
      BaseOptions(
        baseUrl: ApiConstants.getBaseUrl(), // 修改为你的 API 域名
        connectTimeout: const Duration(seconds: 10), // 连接超时时间
        receiveTimeout: const Duration(seconds: 10), // 接收超时时间
        sendTimeout: const Duration(seconds: 10), // 发送超时时间
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // 设置请求拦截器
    _setupRequestInterceptors();

    // 设置响应拦截器
    _setupResponseInterceptors();
  }

  /// 设置请求拦截器
  void _setupRequestInterceptors() {
    // 请求日志拦截器 - 打印请求信息
    dioInstance.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          _logRequest(options);
          handler.next(options);
        },
      ),
    );

    // 认证头拦截器 - 自动添加 Bearer Token
    dioInstance.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          _addAuthHeader(options);
          handler.next(options);
        },
      ),
    );

    // GET 请求防缓存拦截器 - 添加时间戳参数
    dioInstance.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          _addCacheBuster(options);
          handler.next(options);
        },
      ),
    );
  }

  /// 设置响应拦截器
  void _setupResponseInterceptors() {
    // 先添加错误处理拦截器（优先级高）
    DioInterceptor().setupResponseInterceptor(dioInstance);

    // 再添加日志拦截器（优先级低）
    dioInstance.interceptors.add(
      InterceptorsWrapper(
        onResponse: (response, handler) {
          _logResponse(response);
          handler.next(response);
        },
        onError: (error, handler) {
          _logError(error);
          handler.next(error);
        },
      ),
    );
  }

  /// 打印请求日志
  ///
  /// 打印请求的详细信息，包括请求地址、方法、参数和请求头
  void _logRequest(RequestOptions options) {
    final StringBuffer logBuffer = StringBuffer();

    // 记录请求开始时间，用于计算耗时
    options.extra['request_time'] = DateTime.now();

    // 请求基本信息
    logBuffer.writeln('🚀 发起网络请求');
    logBuffer
        .writeln('📍 请求地址: ${options.method.toUpperCase()} ${options.uri}');

    // 请求头信息
    if (options.headers.isNotEmpty) {
      logBuffer.writeln('📋 请求头:');
      options.headers.forEach((key, value) {
        // 隐藏敏感信息
        if (key.toLowerCase() == 'authorization') {
          logBuffer.writeln('  $key: Bearer ***');
        } else {
          logBuffer.writeln('  $key: $value');
        }
      });
    }

    // 查询参数
    if (options.queryParameters.isNotEmpty) {
      logBuffer.writeln('🔍 查询参数:');
      options.queryParameters.forEach((key, value) {
        logBuffer.writeln('  $key: $value');
      });
    }

    // 请求体数据
    if (options.data != null) {
      logBuffer.writeln('📦 请求体:');
      if (options.data is Map) {
        (options.data as Map).forEach((key, value) {
          // 隐藏敏感信息
          if (key.toString().toLowerCase().contains('password') ||
              key.toString().toLowerCase().contains('token')) {
            logBuffer.writeln('  $key: ***');
          } else {
            logBuffer.writeln('  $key: $value');
          }
        });
      } else if (options.data is String) {
        logBuffer.writeln('  ${options.data}');
      } else {
        logBuffer.writeln('  ${options.data}');
      }
    }

    // 超时配置
    logBuffer.writeln('⏱️ 超时配置:');
    logBuffer.writeln('  连接超时: ${options.connectTimeout?.inMilliseconds}ms');
    logBuffer.writeln('  接收超时: ${options.receiveTimeout?.inMilliseconds}ms');
    logBuffer.writeln('  发送超时: ${options.sendTimeout?.inMilliseconds}ms');

    Logger.info(logBuffer.toString());
  }

  /// 打印响应日志
  ///
  /// 打印响应的详细信息，包括状态码、响应头和响应数据
  void _logResponse(Response response) {
    final StringBuffer logBuffer = StringBuffer();

    // 响应基本信息
    logBuffer.writeln('✅ 收到网络响应');
    logBuffer.writeln(
        '📍 响应地址: ${response.requestOptions.method.toUpperCase()} ${response.requestOptions.uri}');
    logBuffer.writeln(
        '📊 状态码: ${response.statusCode} ${response.statusMessage ?? ''}');

    // 响应头信息
    if (response.headers.map.isNotEmpty) {
      logBuffer.writeln('📋 响应头:');
      response.headers.map.forEach((key, values) {
        logBuffer.writeln('  $key: ${values.join(', ')}');
      });
    }

    logBuffer.writeln(response.data);
    EasyLoading.showError(response.data.toString());

    // 响应数据
    if (response.data != null) {
      logBuffer.writeln('📦 响应数据:');
      if (response.data is Map) {
        _logMapData(response.data as Map, logBuffer, 0);
      } else if (response.data is List) {
        logBuffer.writeln('  [数组数据，长度: ${(response.data as List).length}]');
        if ((response.data as List).isNotEmpty) {
          logBuffer.writeln('  ${response.data}');
        }
      } else if (response.data is String) {
        final dataStr = response.data as String;
        if (dataStr.length > 200) {
          logBuffer.writeln('  ${dataStr.substring(0, 200)}...');
        } else {
          logBuffer.writeln('  $dataStr');
        }
      } else {
        logBuffer.writeln('  ${response.data}');
      }
    }

    // 请求耗时
    final requestTime =
        response.requestOptions.extra['request_time'] as DateTime?;
    if (requestTime != null) {
      final duration = DateTime.now().difference(requestTime);
      logBuffer.writeln('⏱️ 请求耗时: ${duration.inMilliseconds}ms');
    }

    Logger.info(logBuffer.toString());
  }

  /// 打印错误日志
  ///
  /// 打印网络请求错误的详细信息
  void _logError(DioException error) {
    final StringBuffer logBuffer = StringBuffer();

    // 错误基本信息
    logBuffer.writeln('❌ 网络请求失败');
    logBuffer.writeln(
        '📍 请求地址: ${error.requestOptions.method.toUpperCase()} ${error.requestOptions.uri}');
    logBuffer.writeln('🚨 错误类型: ${error.type}');
    logBuffer.writeln('📝 错误信息: ${error.message}');

    // 状态码（如果有）
    if (error.response?.statusCode != null) {
      logBuffer.writeln(
          '📊 状态码: ${error.response!.statusCode} ${error.response!.statusMessage ?? ''}');
    }

    // 错误响应数据
    if (error.response?.data != null) {
      logBuffer.writeln('📦 错误响应数据:');
      if (error.response!.data is Map) {
        _logMapData(error.response!.data as Map, logBuffer, 0);
      } else {
        logBuffer.writeln('  ${error.response!.data}');
      }
    }

    // 请求耗时
    final requestTime = error.requestOptions.extra['request_time'] as DateTime?;
    if (requestTime != null) {
      final duration = DateTime.now().difference(requestTime);
      logBuffer.writeln('⏱️ 请求耗时: ${duration.inMilliseconds}ms');
    }

    Logger.error(logBuffer.toString());
  }

  /// 递归打印 Map 数据
  ///
  /// [data] 要打印的数据
  /// [logBuffer] 日志缓冲区
  /// [indent] 缩进级别
  void _logMapData(Map data, StringBuffer logBuffer, int indent) {
    final indentStr = '  ' * (indent + 1);
    data.forEach((key, value) {
      if (value is Map) {
        logBuffer.writeln('$indentStr$key:');
        _logMapData(value, logBuffer, indent + 1);
      } else if (value is List) {
        logBuffer.writeln('$indentStr$key: [数组，长度: ${value.length}]');
        if (value.isNotEmpty && value.length <= 5) {
          logBuffer.writeln('$indentStr  ${value}');
        }
      } else {
        // 隐藏敏感信息
        if (key.toString().toLowerCase().contains('password') ||
            key.toString().toLowerCase().contains('token') ||
            key.toString().toLowerCase().contains('secret')) {
          logBuffer.writeln('$indentStr$key: ***');
        } else {
          final valueStr = value?.toString() ?? 'null';
          if (valueStr.length > 100) {
            logBuffer
                .writeln('$indentStr$key: ${valueStr.substring(0, 100)}...');
          } else {
            logBuffer.writeln('$indentStr$key: $valueStr');
          }
        }
      }
    });
  }

  /// 添加认证头
  ///
  /// 从存储中获取 access token 并添加到请求头
  void _addAuthHeader(RequestOptions options) {
    final token = storage.accessToken;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
  }

  /// 添加防缓存时间戳
  ///
  /// 为 GET 请求添加时间戳参数，防止缓存
  void _addCacheBuster(RequestOptions options) {
    if (options.method.toUpperCase() == 'GET') {
      options.queryParameters['_ts'] = DateTime.now().millisecondsSinceEpoch;
    }
  }

  /// 更新基础 URL
  ///
  /// [newBaseUrl] 新的基础 URL
  void updateBaseUrl(String newBaseUrl) {
    dioInstance.options.baseUrl = newBaseUrl;
  }

  /// 更新超时配置
  ///
  /// [connectTimeout] 连接超时时间
  /// [receiveTimeout] 接收超时时间
  /// [sendTimeout] 发送超时时间
  void updateTimeouts({
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Duration? sendTimeout,
  }) {
    if (connectTimeout != null) {
      dioInstance.options.connectTimeout = connectTimeout;
    }
    if (receiveTimeout != null) {
      dioInstance.options.receiveTimeout = receiveTimeout;
    }
    if (sendTimeout != null) {
      dioInstance.options.sendTimeout = sendTimeout;
    }
  }

  /// 添加自定义请求头
  ///
  /// [headers] 要添加的请求头
  void addHeaders(Map<String, dynamic> headers) {
    dioInstance.options.headers.addAll(headers);
  }

  /// 移除请求头
  ///
  /// [key] 要移除的请求头键名
  void removeHeader(String key) {
    dioInstance.options.headers.remove(key);
  }

  /// 添加语言头
  ///
  /// [language] 语言代码，默认为 'zh-CN'
  void addLanguageHeader(String language) {
    dioInstance.options.headers['Accept-Language'] = language;
  }

  /// 获取 Dio 实例（只读）
  Dio get dio => dioInstance;

  /// 执行网络连接诊断
  ///
  /// 当遇到连接问题时，可以调用此方法进行诊断
  Future<void> diagnoseConnection() async {
    Logger.info('🔧 开始网络连接诊断...');
    await NetworkTest.runFullDiagnosis(ApiConstants.getBaseUrl());

    Logger.info('💡 连接建议:');
    final suggestions =
        NetworkTest.getConnectionSuggestions(ApiConstants.getBaseUrl());
    for (int i = 0; i < suggestions.length; i++) {
      Logger.info('  ${suggestions[i]}');
    }
  }
}
