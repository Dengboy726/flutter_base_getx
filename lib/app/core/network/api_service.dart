import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart' as dio;
import 'package:dio/dio.dart';
import 'package:get/get.dart';

import 'package:path_provider/path_provider.dart';

import '../utils/logger.dart';

import 'dio_client.dart';

/// API 服务基类
///
/// 提供统一的 HTTP 请求接口，包括：
/// - GET、POST、PUT、DELETE 基础请求方法
/// - 文件上传和下载功能
/// - 请求参数和响应数据的统一处理
/// - 错误处理和日志记录
class ApiService extends GetxService {
  /// Dio 实例，用于执行网络请求
  final dio.Dio _dio = Get.find<DioClient>().dioInstance;

  /// 请求缓存
  final Map<String, dynamic> _cache = {};

  /// 正在进行的请求
  final Map<String, Future<dynamic>> _pendingRequests = {};

  /// GET 请求
  ///
  /// [path] 请求路径（相对于 baseUrl）
  /// [queryParameters] 查询参数
  /// [useCache] 是否使用缓存（默认不缓存）
  /// [cacheDuration] 缓存持续时间（秒）
  /// [forceRefresh] 是否强制刷新
  /// [options] 请求选项
  /// 返回响应数据
  Future get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    bool useCache = false, // 默认不缓存
    int cacheDuration = 300, // 5分钟
    bool forceRefresh = false,
    Options? options,
  }) async {
    final cacheKey = _generateCacheKey(path, queryParameters);

    // 检查缓存
    if (useCache && !forceRefresh && _cache.containsKey(cacheKey)) {
      final cachedData = _cache[cacheKey];
      if (cachedData['timestamp'] + (cacheDuration * 1000) >
          DateTime.now().millisecondsSinceEpoch) {
        Logger.debug('使用缓存数据: $path');
        return cachedData['data'];
      }
    }

    // 检查是否有正在进行的相同请求
    if (_pendingRequests.containsKey(cacheKey)) {
      Logger.debug('等待正在进行的请求: $path');
      final result = await _pendingRequests[cacheKey];
      return result;
    }

    // 创建新请求
    final request =
        _executeGetRequest(path, queryParameters, cacheKey, useCache, options);
    _pendingRequests[cacheKey] = request;

    try {
      final result = await request;
      return result;
    } finally {
      await _pendingRequests.remove(cacheKey);
    }
  }

  /// 执行 GET 请求
  Future<dynamic> _executeGetRequest(
    String path,
    Map<String, dynamic>? queryParameters,
    String cacheKey,
    bool useCache,
    Options? options,
  ) async {
    final response = await _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
    );

    // 缓存响应数据
    if (useCache) {
      _cache[cacheKey] = {
        'data': response.data,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };
    }

    return response.data;
  }

  /// POST 请求
  ///
  /// [path] 请求路径（相对于 baseUrl）
  /// [data] 请求体数据
  /// [queryParameters] 查询参数
  /// [options] 请求选项
  /// 返回响应数据
  Future post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    final response = await _dio.post(
      path,
      queryParameters: queryParameters,
      data: data,
      options: options,
    );
    return response.data;
  }

  /// PUT 请求
  ///
  /// [path] 请求路径（相对于 baseUrl）
  /// [data] 请求体数据
  /// [queryParameters] 查询参数
  /// [options] 请求选项
  /// 返回响应数据
  Future put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    final response = await _dio.put(
      path,
      queryParameters: queryParameters,
      data: data,
      options: options,
    );
    return response.data;
  }

  /// DELETE 请求
  ///
  /// [path] 请求路径（相对于 baseUrl）
  /// [data] 请求体数据
  /// [queryParameters] 查询参数
  /// [options] 请求选项
  /// 返回响应数据
  Future delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    final response = await _dio.delete(
      path,
      queryParameters: queryParameters,
      data: data,
      options: options,
    );
    return response.data;
  }

  /// 文件上传
  ///
  /// [path] 上传路径
  /// [filePath] 本地文件路径
  /// [data] 额外的表单数据
  /// [onSendProgress] 上传进度回调
  /// [options] 请求选项
  /// 返回上传结果
  Future uploadFile(
    String path,
    String filePath, {
    Map<String, dynamic>? data,
    dio.ProgressCallback? onSendProgress,
    Options? options,
  }) async {
    final file = File(filePath);
    if (!await file.exists()) {
      throw Exception('文件不存在: $filePath');
    }

    final fileName = filePath.split('/').last;
    final formData = dio.FormData.fromMap({
      'file': await dio.MultipartFile.fromFile(
        filePath,
        filename: fileName,
      ),
      ...?data,
    });

    final response = await _dio.post(
      path,
      data: formData,
      onSendProgress: onSendProgress,
      options: options,
    );

    return response.data;
  }

  /// 文件下载
  ///
  /// [path] 下载路径
  /// [savePath] 保存路径
  /// [onReceiveProgress] 下载进度回调
  /// 返回下载结果
  Future<void> downloadFile(
    String path,
    String savePath, {
    dio.ProgressCallback? onReceiveProgress,
  }) async {
    await _dio.download(
      path,
      savePath,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /// 获取临时目录路径
  ///
  /// 返回应用临时目录路径
  Future<String> getTempDirectory() async {
    final tempDir = await getTemporaryDirectory();
    return tempDir.path;
  }

  /// 获取文档目录路径
  ///
  /// 返回应用文档目录路径
  Future<String> getDocumentDirectory() async {
    final docDir = await getApplicationDocumentsDirectory();
    return docDir.path;
  }

  /// 批量上传文件
  ///
  /// [path] 上传路径
  /// [filePaths] 文件路径列表
  /// [data] 额外的表单数据
  /// [onSendProgress] 上传进度回调
  /// [options] 请求选项
  /// 返回上传结果列表
  Future uploadMultipleFiles(
    String path,
    List<String> filePaths, {
    Map<String, dynamic>? data,
    dio.ProgressCallback? onSendProgress,
    Options? options,
  }) async {
    final files = <dio.MultipartFile>[];
    for (final filePath in filePaths) {
      final file = File(filePath);
      if (!await file.exists()) {
        Logger.warning('文件不存在，跳过: $filePath');
        continue;
      }

      final fileName = filePath.split('/').last;
      files.add(await dio.MultipartFile.fromFile(
        filePath,
        filename: fileName,
      ));
    }

    if (files.isEmpty) {
      throw Exception('没有有效的文件可以上传');
    }

    final formData = dio.FormData.fromMap({
      'files': files,
      ...?data,
    });

    final response = await _dio.post(
      path,
      data: formData,
      onSendProgress: onSendProgress,
      options: options,
    );

    return response.data;
  }

  /// 生成缓存键
  String _generateCacheKey(String path, Map<String, dynamic>? queryParameters) {
    final key = '$path${queryParameters?.toString() ?? ''}';
    final bytes = utf8.encode(key);
    final digest = md5.convert(bytes);
    return digest.toString();
  }
}
