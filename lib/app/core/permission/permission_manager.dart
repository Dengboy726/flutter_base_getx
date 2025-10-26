import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../utils/logger.dart';

/// 权限管理器类
///
/// 采用单例模式，负责应用权限管理
class PermissionManager {
  /// 工厂构造函数，返回单例实例
  factory PermissionManager() => _instance;

  /// 私有构造函数
  PermissionManager._internal();

  /// 单例实例
  static final PermissionManager _instance = PermissionManager._internal();

  /// 检查权限状态
  static Future<PermissionStatus> checkPermission(Permission permission) async {
    final status = await permission.status;
    Logger.info('Permission ${permission.toString()} status: $status');
    return status;
  }

  /// 请求权限
  static Future<bool> requestPermission(Permission permission) async {
    try {
      final status = await permission.request();
      Logger.logUserAction(
        'permission_requested',
        data: {
          'permission': permission.toString(),
          'status': status.toString(),
        },
      );
      return status.isGranted;
    } on Exception catch (e) {
      Logger.error(
        'Permission request failed',
        tag: 'PERMISSION',
        error: e,
      );
      return false;
    }
  }

  /// 请求多个权限
  static Future<Map<Permission, bool>> requestPermissions(
    List<Permission> permissions,
  ) async {
    final results = <Permission, bool>{};

    for (final permission in permissions) {
      results[permission] = await requestPermission(permission);
    }

    Logger.logUserAction(
      'multiple_permissions_requested',
      data: {
        'permissions': permissions.map((p) => p.toString()).toList(),
        'results': results,
      },
    );

    return results;
  }

  /// 检查相机权限
  static Future<bool> checkCameraPermission() async =>
      _checkAndRequestPermission(Permission.camera);

  /// 检查存储权限
  static Future<bool> checkStoragePermission() async =>
      _checkAndRequestPermission(Permission.storage);

  /// 检查位置权限
  static Future<bool> checkLocationPermission() async =>
      _checkAndRequestPermission(Permission.location);

  /// 检查通知权限
  static Future<bool> checkNotificationPermission() async =>
      _checkAndRequestPermission(Permission.notification);

  /// 检查麦克风权限
  static Future<bool> checkMicrophonePermission() async =>
      _checkAndRequestPermission(Permission.microphone);

  /// 检查并请求权限的通用方法
  static Future<bool> _checkAndRequestPermission(Permission permission) async {
    final status = await checkPermission(permission);

    if (status.isGranted) {
      return true;
    }

    if (status.isDenied) {
      return requestPermission(permission);
    }

    if (status.isPermanentlyDenied) {
      _showPermissionDeniedDialog(permission);
      return false;
    }

    return false;
  }

  /// 显示权限被拒绝的对话框
  static void _showPermissionDeniedDialog(Permission permission) {
    Get.dialog(
      AlertDialog(
        title: Text('permission_denied'.tr),
        content: Text('permission_denied_message'.tr),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: Text('cancel'.tr),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              openAppSettings();
            },
            child: Text('open_settings'.tr),
          ),
        ],
      ),
    );
  }

  /// 检查所有必要权限
  static Future<Map<String, bool>> checkAllPermissions() async {
    final permissions = {
      'camera': await checkCameraPermission(),
      'storage': await checkStoragePermission(),
      'location': await checkLocationPermission(),
      'notification': await checkNotificationPermission(),
      'microphone': await checkMicrophonePermission(),
    };

    Logger.logAppState('all_permissions_checked', data: permissions);
    return permissions;
  }

  /// 获取权限状态摘要
  static Future<Map<String, String>> getPermissionStatusSummary() async {
    final permissions = [
      Permission.camera,
      Permission.storage,
      Permission.location,
      Permission.notification,
      Permission.microphone,
    ];

    final summary = <String, String>{};

    for (final permission in permissions) {
      final status = await checkPermission(permission);
      summary[permission.toString()] = status.toString();
    }

    return summary;
  }
}
