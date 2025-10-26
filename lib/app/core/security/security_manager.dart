import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../utils/logger.dart';

/// 安全管理器类
///
/// 采用单例模式，负责应用的安全管理
class SecurityManager {
  /// 工厂构造函数，返回单例实例
  factory SecurityManager() => _instance;

  /// 私有构造函数
  SecurityManager._internal();

  /// 单例实例
  static final SecurityManager _instance = SecurityManager._internal();

  /// 存储实例
  late GetStorage _storage;

  // 加密配置
  static const String _keyPrefix = 'secure_';
  static const int _saltLength = 32;
  static const int _ivLength = 16;

  /// 初始化安全管理器
  Future<void> init() async {
    _storage = GetStorage();
    Logger.info('安全管理器初始化完成');
  }

  /// 生成随机盐
  String _generateSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(_saltLength, (i) => random.nextInt(256));
    return base64Encode(bytes);
  }

  /// 生成随机IV
  String _generateIV() {
    final random = Random.secure();
    final bytes = List<int>.generate(_ivLength, (i) => random.nextInt(256));
    return base64Encode(bytes);
  }

  /// 生成密钥
  String _generateKey(String password, String salt) {
    final key = utf8.encode(password + salt);
    final digest = sha256.convert(key);
    return base64Encode(digest.bytes);
  }

  /// 简单的XOR加密（生产环境应使用更安全的加密算法）
  String _xorEncrypt(String data, String key) {
    final dataBytes = utf8.encode(data);
    final keyBytes = utf8.encode(key);
    final encrypted = <int>[];

    for (var i = 0; i < dataBytes.length; i++) {
      encrypted.add(dataBytes[i] ^ keyBytes[i % keyBytes.length]);
    }

    return base64Encode(encrypted);
  }

  /// 简单的XOR解密
  String _xorDecrypt(String encryptedData, String key) {
    final encryptedBytes = base64Decode(encryptedData);
    final keyBytes = utf8.encode(key);
    final decrypted = <int>[];

    for (var i = 0; i < encryptedBytes.length; i++) {
      decrypted.add(encryptedBytes[i] ^ keyBytes[i % keyBytes.length]);
    }

    return utf8.decode(decrypted);
  }

  /// 加密数据
  String encryptData(String data, String password) {
    try {
      final salt = _generateSalt();
      final iv = _generateIV();
      final key = _generateKey(password, salt);

      final encryptedData = _xorEncrypt(data, key);

      final result = {
        'data': encryptedData,
        'salt': salt,
        'iv': iv,
      };

      return base64Encode(utf8.encode(jsonEncode(result)));
    } catch (e) {
      Logger.error('数据加密失败', tag: 'SECURITY', error: e);
      rethrow;
    }
  }

  /// 解密数据
  String decryptData(String encryptedData, String password) {
    try {
      final decoded = utf8.decode(base64Decode(encryptedData));
      final data = jsonDecode(decoded);

      final salt = data['salt'] as String;
      final encrypted = data['data'] as String;

      final key = _generateKey(password, salt);

      return _xorDecrypt(encrypted, key);
    } catch (e) {
      Logger.error('数据解密失败', tag: 'SECURITY', error: e);
      rethrow;
    }
  }

  /// 安全存储数据
  Future<void> secureStore(String key, String data, String password) async {
    try {
      final encryptedData = encryptData(data, password);
      await _storage.write('$_keyPrefix$key', encryptedData);
      Logger.info('Data securely stored: $key', tag: 'SECURITY');
    } on Exception catch (e) {
      Logger.error(
        'Failed to securely store data: $key',
        tag: 'SECURITY',
        error: e,
      );
      rethrow;
    }
  }

  /// 安全获取数据
  Future<String?> secureGet(String key, String password) async {
    try {
      final encryptedData = _storage.read('$_keyPrefix$key');
      if (encryptedData == null) {
        return null;
      }

      final decryptedData = decryptData(encryptedData, password);
      Logger.info('Data securely retrieved: $key', tag: 'SECURITY');
      return decryptedData;
    } on Exception catch (e) {
      Logger.error(
        'Failed to securely get data: $key',
        tag: 'SECURITY',
        error: e,
      );
      return null;
    }
  }

  /// 生成安全令牌
  String generateSecureToken({int length = 32}) {
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    final random = Random.secure();

    return String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => chars.codeUnitAt(random.nextInt(chars.length)),
      ),
    );
  }

  /// 生成API密钥
  String generateApiKey() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = Random.secure();
    final randomBytes = List<int>.generate(16, (i) => random.nextInt(256));

    final data = '$timestamp${base64Encode(randomBytes)}';
    final digest = sha256.convert(utf8.encode(data));

    return base64Encode(digest.bytes);
  }

  /// 验证数据完整性
  bool verifyDataIntegrity(String data, String hash) {
    try {
      final dataHash = sha256.convert(utf8.encode(data)).toString();
      return dataHash == hash;
    } on Exception catch (e) {
      Logger.error(
        'Failed to verify data integrity',
        tag: 'SECURITY',
        error: e,
      );
      return false;
    }
  }

  /// 计算数据哈希
  String calculateHash(String data) =>
      sha256.convert(utf8.encode(data)).toString();

  /// 安全删除数据
  Future<void> secureDelete(String key) async {
    try {
      await _storage.remove('$_keyPrefix$key');
      Logger.info('Data securely deleted: $key', tag: 'SECURITY');
    } on Exception catch (e) {
      Logger.error(
        'Failed to securely delete data: $key',
        tag: 'SECURITY',
        error: e,
      );
    }
  }

  /// 清理所有安全数据
  Future<void> clearAllSecureData() async {
    try {
      final keys = _storage.getKeys();
      final secureKeys =
          keys.where((key) => key.startsWith(_keyPrefix)).toList();

      for (final key in secureKeys) {
        await _storage.remove(key);
      }

      Logger.info('All secure data cleared', tag: 'SECURITY');
    } on Exception catch (e) {
      Logger.error(
        'Failed to clear all secure data',
        tag: 'SECURITY',
        error: e,
      );
    }
  }

  /// 获取安全数据统计
  Map<String, dynamic> getSecurityStats() {
    try {
      final keys = _storage.getKeys();
      final secureKeys =
          keys.where((key) => key.startsWith(_keyPrefix)).toList();

      return {
        'secure_data_count': secureKeys.length,
        'secure_keys': secureKeys,
      };
    } on Exception catch (e) {
      Logger.error(
        'Failed to get security stats',
        tag: 'SECURITY',
        error: e,
      );
      return {};
    }
  }

  /// 检查数据是否存在
  bool hasSecureData(String key) => _storage.hasData('$_keyPrefix$key');

  /// 生成密码强度评分
  int calculatePasswordStrength(String password) {
    var score = 0;

    // 长度检查
    if (password.length >= 8) {
      score += 1;
    }
    if (password.length >= 12) {
      score += 1;
    }
    if (password.length >= 16) {
      score += 1;
    }

    // 字符类型检查
    if (password.contains(RegExp('[a-z]'))) {
      score += 1;
    }
    if (password.contains(RegExp('[A-Z]'))) {
      score += 1;
    }
    if (password.contains(RegExp('[0-9]'))) {
      score += 1;
    }
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      score += 1;
    }

    // 常见模式检查
    if (!password.contains(RegExp(r'(.)\1{2,}'))) {
      score += 1; // 无重复字符
    }
    if (!password.contains(RegExp('(123|abc|qwe)'))) {
      score += 1; // 无常见序列
    }

    return score;
  }

  /// 获取密码强度描述
  String getPasswordStrengthDescription(String password) {
    final strength = calculatePasswordStrength(password);

    if (strength <= 3) {
      return 'password_strength_weak'.tr;
    }
    if (strength <= 6) {
      return 'password_strength_medium'.tr;
    }
    if (strength <= 8) {
      return 'password_strength_strong'.tr;
    }
    return 'password_strength_very_strong'.tr;
  }
}
