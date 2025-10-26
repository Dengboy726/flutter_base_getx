import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:timezone/timezone.dart' as tz;

import '../utils/logger.dart';

/// 本地通知服务类
///
/// 继承自GetxService，负责本地通知管理
class NotificationService extends GetxService {
  /// 获取通知服务实例
  static NotificationService get instance => Get.find<NotificationService>();

  /// 本地通知插件
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// 服务是否已初始化
  final RxBool isInitialized = false.obs;

  /// 是否有通知权限
  final RxBool hasPermission = false.obs;

  /// 通知数量
  final RxInt notificationCount = 0.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await initialize();
  }

  /// 初始化通知服务
  Future<void> initialize() async {
    try {
      // 初始化本地通知
      await _initializeLocalNotifications();

      // 检查权限
      await _checkPermission();

      isInitialized.value = true;
      Logger.info('本地通知服务初始化成功');
    } on Exception catch (e) {
      Logger.error(
        '通知服务初始化失败',
        tag: 'NOTIFICATION',
        error: e,
      );
    }
  }

  /// 初始化本地通知
  Future<void> _initializeLocalNotifications() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  /// 检查通知权限
  Future<void> _checkPermission() async {
    try {
      final settings =
          await _localNotifications.getNotificationAppLaunchDetails();
      hasPermission.value = settings?.notificationResponse != null;

      Logger.info('通知权限检查完成: ${hasPermission.value}');
    } on Exception catch (e) {
      Logger.error(
        '检查通知权限失败',
        tag: 'NOTIFICATION',
        error: e,
      );
    }
  }

  /// 请求通知权限
  Future<bool> requestPermission() async {
    try {
      // 对于本地通知，权限通常在初始化时自动请求
      // 这里可以添加额外的权限检查逻辑
      hasPermission.value = true;
      Logger.info('Notification permission requested');
      return true;
    } on Exception catch (e) {
      Logger.error(
        'Failed to request notification permission',
        tag: 'NOTIFICATION',
        error: e,
      );
      return false;
    }
  }

  /// 显示本地通知
  Future<void> _showLocalNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'base_flutter_channel',
      'Base Flutter Notifications',
      channelDescription: 'Base Flutter app notifications',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title,
      body,
      details,
      payload: payload,
    );
  }

  /// 通知点击处理
  void _onNotificationTapped(NotificationResponse response) {
    Logger.info('Notification tapped: ${response.payload}');

    if (response.payload != null) {
      // 处理通知数据
      try {
        // 这里可以解析payload并导航到相应页面
        Get.snackbar('通知', '您点击了通知');
      } on Exception catch (e) {
        Logger.error(
          'Failed to handle notification tap',
          tag: 'NOTIFICATION',
          error: e,
        );
      }
    }
  }

  /// 发送定时通知
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    try {
      const androidDetails = AndroidNotificationDetails(
        'base_flutter_channel',
        'Base Flutter Notifications',
        channelDescription: 'Base Flutter app notifications',
        importance: Importance.high,
        priority: Priority.high,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      const details = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      // 将DateTime转换为TZDateTime
      final tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);

      await _localNotifications.zonedSchedule(
        id,
        title,
        body,
        tzScheduledDate,
        details,
        payload: payload,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );

      notificationCount.value++;
      Logger.info('Scheduled notification: $title at $scheduledDate');
    } on Exception catch (e) {
      Logger.error(
        'Failed to schedule notification',
        tag: 'NOTIFICATION',
        error: e,
      );
    }
  }

  /// 取消定时通知
  Future<void> cancelScheduledNotification(int id) async {
    try {
      await _localNotifications.cancel(id);
      notificationCount.value =
          (notificationCount.value - 1).clamp(0, double.infinity).toInt();
      Logger.info('Cancelled scheduled notification: $id');
    } on Exception catch (e) {
      Logger.error(
        'Failed to cancel scheduled notification: $id',
        tag: 'NOTIFICATION',
        error: e,
      );
    }
  }

  /// 发送本地通知
  Future<void> sendLocalNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    await _showLocalNotification(
      title: title,
      body: body,
      payload: payload,
    );
  }

  /// 清除所有通知
  Future<void> clearAllNotifications() async {
    await _localNotifications.cancelAll();
    Logger.info('All notifications cleared');
  }

  /// 清除特定通知
  Future<void> clearNotification(int id) async {
    await _localNotifications.cancel(id);
    Logger.info('Notification $id cleared');
  }

  /// 获取通知设置
  Future<Map<String, dynamic>> getNotificationSettings() async {
    try {
      final pendingNotifications =
          await _localNotifications.pendingNotificationRequests();

      return {
        'is_initialized': isInitialized.value,
        'has_permission': hasPermission.value,
        'notification_count': notificationCount.value,
        'pending_notifications': pendingNotifications.length,
        'service_type': 'Local Notifications Only',
      };
    } on Exception catch (e) {
      Logger.error(
        'Failed to get notification settings',
        tag: 'NOTIFICATION',
        error: e,
      );
      return {};
    }
  }
}

/// 本地通知服务已重构完成
/// 现在只支持本地通知功能，不依赖Firebase
