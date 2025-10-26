import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../utils/logger.dart';

/// 数据库助手类
/// 
/// 采用单例模式，确保全局只有一个数据库连接实例
/// 负责管理SQLite数据库的所有操作，包括：
/// - 数据库初始化和连接管理
/// - 表结构创建和版本升级
/// - 数据增删改查操作
/// - 事务处理和错误管理
/// 
/// 主要功能：
/// - 用户数据管理
/// - 消息数据管理
/// - 缓存数据管理
/// - 设置数据管理
/// - 日志数据管理
class DatabaseHelper {
  /// 工厂构造函数，返回单例实例
  factory DatabaseHelper() => _instance;
  
  /// 私有构造函数，防止外部直接实例化
  DatabaseHelper._internal();

  /// 单例实例
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  /// 数据库实例
  static Database? _database;
  
  /// 数据库文件名
  static const String _databaseName = 'base_flutter.db';
  
  /// 数据库版本号
  /// 用于数据库升级和迁移
  static const int _databaseVersion = 1;

  /// 获取数据库实例
  /// 
  /// 如果数据库尚未初始化，则先初始化数据库
  /// 如果数据库已初始化，则直接返回现有实例
  /// 
  /// 使用懒加载模式，只有在需要时才初始化数据库
  /// 这样可以提高应用启动性能
  /// 
  /// @return Future&lt;Database&gt; 数据库实例
  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  /// 初始化数据库
  /// 
  /// 创建数据库连接并设置相关回调函数
  /// 包括数据库创建、升级和打开时的处理
  /// 
  /// 初始化流程：
  /// 1. 获取数据库存储路径
  /// 2. 构建完整的数据库文件路径
  /// 3. 打开数据库连接
  /// 4. 设置版本管理和回调函数
  /// 
  /// @return Future&lt;Database&gt; 初始化完成的数据库实例
  Future<Database> _initDatabase() async {
    try {
      // 获取数据库存储路径
      final databasesPath = await getDatabasesPath();
      // 构建完整的数据库文件路径
      final path = join(databasesPath, _databaseName);
      
      // 记录数据库初始化日志
      Logger.info('正在初始化数据库: $path');
      
      // 打开数据库连接
      return await openDatabase(
        path,                              // 数据库文件路径
        version: _databaseVersion,        // 数据库版本
        onCreate: _onCreate,               // 数据库创建回调
        onUpgrade: _onUpgrade,             // 数据库升级回调
        onOpen: _onOpen,                  // 数据库打开回调
      );
    } catch (e) {
      // 记录数据库初始化失败日志
      Logger.error('数据库初始化失败', tag: 'DATABASE', error: e);
      rethrow;
    }
  }

  /// 创建数据库表
  /// 
  /// 在数据库首次创建时调用，用于创建所有必要的表结构
  /// 包括用户表、消息表、缓存表、日志表等
  /// 
  /// 表结构设计：
  /// - 用户表：存储用户基本信息
  /// - 消息表：存储消息数据
  /// - 缓存表：存储缓存数据
  /// - 日志表：存储日志数据
  /// 
  /// @param db 数据库实例
  /// @param version 数据库版本号
  Future<void> _onCreate(Database db, int version) async {
    try {
      // 创建用户表
      // 存储用户的基本信息，包括用户名、邮箱、头像等
      await db.execute('''
        CREATE TABLE users (
          id INTEGER PRIMARY KEY AUTOINCREMENT,    -- 用户ID，自增主键
          username TEXT NOT NULL UNIQUE,           -- 用户名，唯一约束
          email TEXT NOT NULL UNIQUE,              -- 邮箱，唯一约束
          avatar TEXT,                             -- 头像URL
          created_at INTEGER NOT NULL,            -- 创建时间（时间戳）
          updated_at INTEGER NOT NULL              -- 更新时间（时间戳）
        )
      ''');

      // 创建消息表
      // 存储应用内的消息数据，支持不同类型的消息
      await db.execute('''
        CREATE TABLE messages (
          id INTEGER PRIMARY KEY AUTOINCREMENT,    -- 消息ID，自增主键
          title TEXT NOT NULL,                     -- 消息标题
          content TEXT NOT NULL,                   -- 消息内容
          type TEXT NOT NULL,                      -- 消息类型
          is_read INTEGER NOT NULL DEFAULT 0,      -- 是否已读（0=未读，1=已读）
          created_at INTEGER NOT NULL,            -- 创建时间（时间戳）
          updated_at INTEGER NOT NULL              -- 更新时间（时间戳）
        )
      ''');

      // 创建缓存表
      // 存储应用缓存数据，支持过期时间管理
      await db.execute('''
        CREATE TABLE cache (
          key TEXT PRIMARY KEY,                    -- 缓存键，主键
          value TEXT NOT NULL,                     -- 缓存值
          expiration_time INTEGER NOT NULL,        -- 过期时间（时间戳）
          created_at INTEGER NOT NULL              -- 创建时间（时间戳）
        )
      ''');

      // 创建日志表
      // 存储应用日志数据，用于问题排查和性能分析
      await db.execute('''
        CREATE TABLE logs (
          id INTEGER PRIMARY KEY AUTOINCREMENT,    -- 日志ID，自增主键
          level TEXT NOT NULL,                     -- 日志级别
          message TEXT NOT NULL,                   -- 日志消息
          tag TEXT,                                -- 日志标签
          data TEXT,                               -- 附加数据（JSON格式）
          created_at INTEGER NOT NULL              -- 创建时间（时间戳）
        )
      ''');

      // 性能指标表
      await db.execute('''
        CREATE TABLE performance_metrics (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          value REAL NOT NULL,
          unit TEXT NOT NULL,
          tags TEXT,
          created_at INTEGER NOT NULL
        )
      ''');

      Logger.info('数据库表创建成功');
    } catch (e) {
      Logger.error(
        'Failed to create database tables',
        tag: 'DATABASE',
        error: e,
      );
      rethrow;
    }
  }

  /// 数据库升级
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    try {
      Logger.info(
        'Upgrading database from version $oldVersion to $newVersion',
      );
      
      // 这里可以添加数据库升级逻辑
      // 例如：添加新表、修改表结构等
      
    } catch (e) {
      Logger.error('Failed to upgrade database', tag: 'DATABASE', error: e);
      rethrow;
    }
  }

  /// 数据库打开
  Future<void> _onOpen(Database db) async {
    Logger.info('Database opened successfully');
  }

  /// 关闭数据库
  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
      Logger.info('Database closed');
    }
  }

  /// 删除数据库
  Future<void> deleteDatabase() async {
    try {
      final databasesPath = await getDatabasesPath();
      final path = join(databasesPath, _databaseName);
      await databaseFactory.deleteDatabase(path);
      _database = null;
      Logger.info('Database deleted');
    } catch (e) {
      Logger.error('Failed to delete database', tag: 'DATABASE', error: e);
      rethrow;
    }
  }

  /// 获取数据库统计信息
  Future<Map<String, dynamic>> getDatabaseStats() async {
    try {
      final db = await database;
      
      final userCount = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM users'),
      ) ?? 0;
      
      final messageCount = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM messages'),
      ) ?? 0;
      
      final cacheCount = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM cache'),
      ) ?? 0;
      
      final logCount = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM logs'),
      ) ?? 0;
      
      final performanceCount = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM performance_metrics'),
      ) ?? 0;

      return {
        'users': userCount,
        'messages': messageCount,
        'cache': cacheCount,
        'logs': logCount,
        'performance_metrics': performanceCount,
        'total_records': userCount + 
            messageCount + 
            cacheCount + 
            logCount + 
            performanceCount,
      };
    } on Exception catch (e) {
      Logger.error('Failed to get database stats', tag: 'DATABASE', error: e);
      return {};
    }
  }

  /// 清理过期数据
  Future<void> cleanExpiredData() async {
    try {
      final db = await database;
      final now = DateTime.now().millisecondsSinceEpoch;
      
      // 清理过期缓存
      await db.delete(
        'cache',
        where: 'expiration_time < ?',
        whereArgs: [now],
      );
      
      // 清理旧日志（保留最近30天）
      final thirtyDaysAgo = DateTime.now()
          .subtract(const Duration(days: 30))
          .millisecondsSinceEpoch;
      await db.delete(
        'logs',
        where: 'created_at < ?',
        whereArgs: [thirtyDaysAgo],
      );
      
      // 清理旧性能指标（保留最近7天）
      final sevenDaysAgo = DateTime.now()
          .subtract(const Duration(days: 7))
          .millisecondsSinceEpoch;
      await db.delete(
        'performance_metrics',
        where: 'created_at < ?',
        whereArgs: [sevenDaysAgo],
      );
      
      Logger.info('Expired data cleaned successfully');
    } on Exception catch (e) {
      Logger.error('Failed to clean expired data', tag: 'DATABASE', error: e);
    }
  }

  /// 执行事务
  Future<T> transaction<T>(Future<T> Function(Transaction txn) action) async {
    final db = await database;
    return db.transaction(action);
  }

  /// 执行原始SQL
  Future<List<Map<String, dynamic>>> rawQuery(
    String sql, {
    List<Object?>? arguments,
  }) async {
    final db = await database;
    return db.rawQuery(sql, arguments);
  }

  /// 执行原始SQL（无返回值）
  Future<int> rawUpdate(
    String sql, {
    List<Object?>? arguments,
  }) async {
    final db = await database;
    return db.rawUpdate(sql, arguments);
  }
}
