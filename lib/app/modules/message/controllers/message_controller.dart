import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/logger.dart';

/// * 消息控制器类
/// *
/// * 继承自GetxController，负责消息功能的业务逻辑管理
/// * 包括消息列表、搜索、状态管理等
/// *
/// * 主要功能：
/// * - 消息列表展示
/// * - 消息搜索功能
/// * - 消息状态管理
/// * - 消息操作处理
/// * - 消息通知管理
class MessageController extends GetxController {
  // ==================== 消息数据 ====================

  /// 消息列表
  /// 存储所有消息数据，支持响应式更新
  final RxList<Map<String, dynamic>> messages = <Map<String, dynamic>>[].obs;

  // ==================== 状态管理 ====================

  /// 加载状态
  /// 标识消息列表是否正在加载中
  final RxBool isLoading = false.obs;

  // ==================== 搜索功能 ====================

  /// 搜索控制器
  /// 用于管理消息搜索输入框的状态和内容
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _loadMessages();
    Logger.logAppState('message_controller_initialized');
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // 加载消息列表
  void _loadMessages() {
    isLoading.value = true;

    // 模拟加载财务管理消息数据
    Future.delayed(const Duration(seconds: 1), () {
      messages.value = [
        {
          'id': '1',
          'title': 'Transaction Completed',
          'content':
              r'Your payment of $85.50 to Supermarket has been processed successfully.',
          'time': '2 hours ago',
          'isRead': false,
          'type': 'transaction',
          'priority': 'normal',
        },
        {
          'id': '2',
          'title': 'Security Alert',
          'content':
              'New login detected from an unrecognized device. Please verify if this was you.',
          'time': '4 hours ago',
          'isRead': false,
          'type': 'security',
          'priority': 'high',
        },
        {
          'id': '3',
          'title': 'Investment Update',
          'content':
              'Your portfolio has gained 2.3% this week. Check your investments for details.',
          'time': '1 day ago',
          'isRead': true,
          'type': 'investment',
          'priority': 'normal',
        },
        {
          'id': '4',
          'title': 'Bill Payment Reminder',
          'content':
              r'Your electricity bill of $120.00 is due in 3 days. Pay now to avoid late fees.',
          'time': '2 days ago',
          'isRead': true,
          'type': 'transaction',
          'priority': 'normal',
        },
        {
          'id': '5',
          'title': 'Budget Alert',
          'content':
              "You've spent 85% of your monthly food budget. Consider reducing expenses.",
          'time': '3 days ago',
          'isRead': true,
          'type': 'system',
          'priority': 'normal',
        },
        {
          'id': '6',
          'title': 'Promotional Offer',
          'content':
              'Get 2% cashback on all grocery purchases this month. Terms and conditions apply.',
          'time': '1 week ago',
          'isRead': true,
          'type': 'promotion',
          'priority': 'normal',
        },
        {
          'id': '7',
          'title': 'Account Security',
          'content':
              'Your password has been successfully updated. Your account is now more secure.',
          'time': '1 week ago',
          'isRead': true,
          'type': 'security',
          'priority': 'normal',
        },
        {
          'id': '8',
          'title': 'Salary Deposit',
          'content':
              r'Your monthly salary of $5,000.00 has been deposited to your account.',
          'time': '2 weeks ago',
          'isRead': true,
          'type': 'transaction',
          'priority': 'normal',
        },
      ];

      isLoading.value = false;
      Logger.info('Messages loaded: ${messages.length} items');
    });
  }

  /// 刷新消息列表
  void refreshMessages() {
    Logger.logUserAction('refresh_messages');
    _loadMessages();
  }

  /// 标记消息为已读
  void markAsRead(String messageId) {
    final index = messages.indexWhere(
      (msg) => msg['id'] == messageId,
    );
    if (index != -1) {
      messages[index]['isRead'] = true;
      messages.refresh();
      Logger.logUserAction(
        'message_marked_as_read',
        data: {'message_id': messageId},
      );
    }
  }

  /// 删除消息
  void deleteMessage(String messageId) {
    messages.removeWhere(
      (msg) => msg['id'] == messageId,
    );
    Logger.logUserAction('message_deleted', data: {'message_id': messageId});
  }

  /// 搜索消息
  void searchMessages(String query) {
    if (query.isEmpty) {
      _loadMessages();
      return;
    }

    // 这里应该实现搜索逻辑
    Logger.logUserAction('search_messages', data: {'query': query});
  }

  /// 获取未读消息数量
  int get unreadCount => messages.where((msg) => !msg['isRead']).length;

  /// 清空所有消息
  void clearAllMessages() {
    Get.dialog(
      AlertDialog(
        title: Text('confirm'.tr),
        content: Text('message_clear_confirm'.tr),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: Text('cancel'.tr),
          ),
          TextButton(
            onPressed: () {
              messages.clear();
              Get.back();
              Logger.logUserAction('all_messages_cleared');
            },
            child: Text('confirm'.tr),
          ),
        ],
      ),
    );
  }
}
