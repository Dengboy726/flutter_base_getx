import 'dart:io';
import 'package:dio/dio.dart';
import '../utils/logger.dart';

/// 网络连接测试工具
///
/// 用于诊断网络连接问题，包括：
/// - 基础网络连通性测试
/// - API服务器连接测试
/// - DNS解析测试
/// - 超时测试
class NetworkTest {
  static final Dio _dio = Dio();

  /// 测试基础网络连接
  ///
  /// 测试设备是否能访问互联网
  static Future<bool> testBasicConnectivity() async {
    try {
      Logger.info('🔍 开始测试基础网络连接...');

      // 测试DNS解析
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        Logger.info('✅ DNS解析正常: ${result[0].address}');
        return true;
      }
    } catch (e) {
      Logger.error('❌ DNS解析失败: $e');
    }
    return false;
  }

  /// 测试API服务器连接
  ///
  /// [baseUrl] API基础URL
  /// [timeout] 超时时间（秒）
  static Future<bool> testApiConnection(String baseUrl,
      {int timeout = 10}) async {
    try {
      Logger.info('🔍 开始测试API服务器连接: $baseUrl');

      final dio = Dio(BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(seconds: timeout),
        receiveTimeout: Duration(seconds: timeout),
      ));

      // 尝试访问根路径
      final response = await dio.get('/');
      Logger.info('✅ API服务器连接成功: ${response.statusCode}');
      return true;
    } on DioException catch (e) {
      Logger.error('❌ API服务器连接失败:');
      Logger.error('  错误类型: ${e.type}');
      Logger.error('  错误信息: ${e.message}');

      if (e.response != null) {
        Logger.error('  状态码: ${e.response!.statusCode}');
      }

      return false;
    } catch (e) {
      Logger.error('❌ 未知错误: $e');
      return false;
    }
  }

  /// 测试HTTPS连接
  ///
  /// [url] 要测试的HTTPS URL
  static Future<bool> testHttpsConnection(String url) async {
    try {
      Logger.info('🔍 开始测试HTTPS连接: $url');

      final response = await _dio.get(url);
      Logger.info('✅ HTTPS连接成功: ${response.statusCode}');
      return true;
    } on DioException catch (e) {
      Logger.error('❌ HTTPS连接失败:');
      Logger.error('  错误类型: ${e.type}');
      Logger.error('  错误信息: ${e.message}');
      return false;
    }
  }

  /// 测试本地服务器连接
  ///
  /// [host] 主机地址
  /// [port] 端口号
  static Future<bool> testLocalServer(String host, int port) async {
    try {
      Logger.info('🔍 开始测试本地服务器: $host:$port');

      final socket =
          await Socket.connect(host, port, timeout: Duration(seconds: 5));
      socket.destroy();
      Logger.info('✅ 本地服务器连接成功');
      return true;
    } catch (e) {
      Logger.error('❌ 本地服务器连接失败: $e');
      return false;
    }
  }

  /// 执行完整的网络诊断
  ///
  /// [apiBaseUrl] API基础URL
  static Future<void> runFullDiagnosis(String apiBaseUrl) async {
    Logger.info('🚀 开始网络连接诊断...');
    Logger.info('=' * 50);

    // 1. 测试基础网络连接
    final basicConnectivity = await testBasicConnectivity();
    Logger.info('基础网络连接: ${basicConnectivity ? "✅ 正常" : "❌ 失败"}');
    Logger.info('');

    // 2. 测试API服务器连接
    final apiConnection = await testApiConnection(apiBaseUrl);
    Logger.info('API服务器连接: ${apiConnection ? "✅ 正常" : "❌ 失败"}');
    Logger.info('');

    // 3. 如果是HTTPS，测试HTTPS连接
    if (apiBaseUrl.startsWith('https://')) {
      final httpsConnection = await testHttpsConnection(apiBaseUrl);
      Logger.info('HTTPS连接: ${httpsConnection ? "✅ 正常" : "❌ 失败"}');
      Logger.info('');
    }

    // 4. 如果是本地地址，测试本地服务器
    if (apiBaseUrl.contains('127.0.0.1') || apiBaseUrl.contains('localhost')) {
      final localConnection = await testLocalServer('127.0.0.1', 8080);
      Logger.info('本地服务器连接: ${localConnection ? "✅ 正常" : "❌ 失败"}');
      Logger.info('');
    }

    Logger.info('=' * 50);
    Logger.info('🏁 网络诊断完成');
  }

  /// 获取网络连接建议
  ///
  /// [apiBaseUrl] API基础URL
  static List<String> getConnectionSuggestions(String apiBaseUrl) {
    final suggestions = <String>[];

    if (apiBaseUrl.contains('127.0.0.1') || apiBaseUrl.contains('localhost')) {
      suggestions.addAll([
        '1. 确保本地服务器已启动并运行在指定端口',
        '2. 检查防火墙是否阻止了连接',
        '3. 尝试使用 10.0.2.2 替代 127.0.0.1（Android模拟器）',
        '4. 检查端口是否被其他程序占用',
        '5. 尝试使用公共测试API进行测试',
      ]);
    } else if (apiBaseUrl.startsWith('https://')) {
      suggestions.addAll([
        '1. 检查SSL证书是否有效',
        '2. 确认服务器地址是否正确',
        '3. 检查网络防火墙设置',
        '4. 尝试使用HTTP协议进行测试',
      ]);
    } else {
      suggestions.addAll([
        '1. 检查网络连接是否正常',
        '2. 确认API服务器地址是否正确',
        '3. 检查DNS解析是否正常',
        '4. 尝试使用HTTPS协议',
      ]);
    }

    return suggestions;
  }
}
