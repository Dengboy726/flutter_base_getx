import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import '../utils/logger.dart';

/// 缓存管理器
/// 
/// 提供完整的缓存管理功能，包括：
/// - 数据缓存存储和读取
/// - 缓存过期时间管理
/// - 缓存元数据管理
/// - 缓存清理和优化
/// - 缓存统计和监控
class CacheManager {
  /// 工厂构造函数，返回单例实例
  factory CacheManager() => _instance;
  
  /// 私有构造函数，防止外部直接实例化
  CacheManager._internal();
  
  /// 单例实例
  static final CacheManager _instance = CacheManager._internal();

  /// 存储实例
  late GetStorage _storage;
  
  // ==================== 缓存配置 ====================
  
  /// 缓存数据前缀
  /// 用于区分缓存数据和其他存储数据
  static const String _cachePrefix = 'cache_';
  
  /// 缓存元数据前缀
  /// 用于存储缓存的元数据信息
  static const String _metadataPrefix = 'metadata_';
  
  /// 默认过期时间（小时）
  /// 当未指定过期时间时使用此值
  static const int defaultExpirationHours = 24;
  
  /// 初始化缓存管理器
  Future<void> init() async {
    _storage = GetStorage();
    Logger.info('缓存管理器初始化完成');
  }
  
  /// 设置缓存数据
  Future<void> setCache(String key, Object data, {int? expirationHours}) async {
    try {
      final cacheKey = '$_cachePrefix$key';
      final metadataKey = '$_metadataPrefix$key';
      
      final expiration = expirationHours ?? defaultExpirationHours;
      final expirationTime = DateTime.now().add(Duration(hours: expiration));
      
      // 存储数据
      await _storage.write(cacheKey, jsonEncode(data));
      
      // 存储元数据
      final metadata = {
        'expiration_time': expirationTime.toIso8601String(),
        'created_time': DateTime.now().toIso8601String(),
        'size': jsonEncode(data).length,
      };
      await _storage.write(metadataKey, jsonEncode(metadata));
      
      Logger.info('缓存已设置: $key', tag: 'CACHE');
    } on Exception catch (e) {
      Logger.error('设置缓存失败: $key', tag: 'CACHE', error: e);
    }
  }
  
  /// 获取缓存数据
  Future<T?> getCache<T>(String key) async {
    try {
      final cacheKey = '$_cachePrefix$key';
      final metadataKey = '$_metadataPrefix$key';
      
      // 检查是否存在
      if (!_storage.hasData(cacheKey)) {
        return null;
      }
      
      // 检查是否过期
      if (_storage.hasData(metadataKey)) {
        final metadataJson = _storage.read(metadataKey);
        final metadata = jsonDecode(metadataJson);
        final expirationTime = DateTime.parse(metadata['expiration_time']);
        
        if (DateTime.now().isAfter(expirationTime)) {
          await removeCache(key);
          Logger.info('Cache expired: $key', tag: 'CACHE');
          return null;
        }
      }
      
      // 获取数据
      final dataJson = _storage.read(cacheKey);
      final data = jsonDecode(dataJson);
      
      Logger.info('Cache hit: $key', tag: 'CACHE');
      return data as T?;
    } on Exception catch (e) {
      Logger.error('Failed to get cache: $key', tag: 'CACHE', error: e);
      return null;
    }
  }
  
  /// 移除缓存
  Future<void> removeCache(String key) async {
    try {
      final cacheKey = '$_cachePrefix$key';
      final metadataKey = '$_metadataPrefix$key';
      
      await _storage.remove(cacheKey);
      await _storage.remove(metadataKey);
      
      Logger.info('Cache removed: $key', tag: 'CACHE');
    } on Exception catch (e) {
      Logger.error('Failed to remove cache: $key', tag: 'CACHE', error: e);
    }
  }
  
  /// 清除所有缓存
  Future<void> clearAllCache() async {
    try {
      final keys = _storage.getKeys();
      final cacheKeys = keys
          .where((key) => key.startsWith(_cachePrefix))
          .toList();
      final metadataKeys = keys
          .where((key) => key.startsWith(_metadataPrefix))
          .toList();
      
      for (final key in cacheKeys) {
        await _storage.remove(key);
      }
      
      for (final key in metadataKeys) {
        await _storage.remove(key);
      }
      
      Logger.info('All cache cleared', tag: 'CACHE');
    } on Exception catch (e) {
      Logger.error('Failed to clear all cache', tag: 'CACHE', error: e);
    }
  }
  
  /// 清理过期缓存
  Future<void> cleanExpiredCache() async {
    try {
      final keys = _storage.getKeys();
      final metadataKeys = keys
          .where((key) => key.startsWith(_metadataPrefix))
          .toList();
      
      for (final metadataKey in metadataKeys) {
        try {
          final metadataJson = _storage.read(metadataKey);
          final metadata = jsonDecode(metadataJson);
          final expirationTime = DateTime.parse(metadata['expiration_time']);
          
          if (DateTime.now().isAfter(expirationTime)) {
            final cacheKey = metadataKey
                .replaceFirst(_metadataPrefix, _cachePrefix);
            await _storage.remove(cacheKey);
            await _storage.remove(metadataKey);
            Logger.info('Expired cache cleaned: $cacheKey', tag: 'CACHE');
          }
        } on Exception {
          Logger.warning(
            'Failed to clean cache metadata: $metadataKey',
            tag: 'CACHE',
          );
        }
      }
    } on Exception catch (e) {
      Logger.error('Failed to clean expired cache', tag: 'CACHE', error: e);
    }
  }
  
  /// 获取缓存统计信息
  Map<String, dynamic> getCacheStats() {
    try {
      final keys = _storage.getKeys();
      final cacheKeys = keys
          .where((key) => key.startsWith(_cachePrefix))
          .toList();
      final metadataKeys = keys
          .where((key) => key.startsWith(_metadataPrefix))
          .toList();
      
      var totalSize = 0;
      var expiredCount = 0;
      var validCount = 0;
      
      for (final metadataKey in metadataKeys) {
        try {
          final metadataJson = _storage.read(metadataKey);
          final metadata = jsonDecode(metadataJson);
          final expirationTime = DateTime.parse(metadata['expiration_time']);
          final size = (metadata['size'] ?? 0) as int;
          
          totalSize += size;
          
          if (DateTime.now().isAfter(expirationTime)) {
            expiredCount++;
          } else {
            validCount++;
          }
        } on Exception {
          Logger.warning(
            'Failed to read cache metadata: $metadataKey',
            tag: 'CACHE',
          );
        }
      }
      
      return {
        'total_caches': cacheKeys.length,
        'valid_caches': validCount,
        'expired_caches': expiredCount,
        'total_size_bytes': totalSize,
        'total_size_mb': (totalSize / 1024 / 1024).toStringAsFixed(2),
      };
    } on Exception catch (e) {
      Logger.error('Failed to get cache stats', tag: 'CACHE', error: e);
      return {};
    }
  }
  
  /// 检查缓存是否存在
  bool hasCache(String key) {
    final cacheKey = '$_cachePrefix$key';
    return _storage.hasData(cacheKey);
  }
  
  /// 检查缓存是否过期
  bool isCacheExpired(String key) {
    try {
      final metadataKey = '$_metadataPrefix$key';
      if (!_storage.hasData(metadataKey)) {
        return true;
      }
      
      final metadataJson = _storage.read(metadataKey);
      final metadata = jsonDecode(metadataJson);
      final expirationTime = DateTime.parse(metadata['expiration_time']);
      
      return DateTime.now().isAfter(expirationTime);
    } on Exception catch (e) {
      Logger.error(
        'Failed to check cache expiration: $key',
        tag: 'CACHE',
        error: e,
      );
      return true;
    }
  }
}
