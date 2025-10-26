import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/message_controller.dart';

/// 财务管理消息页面视图类
///
/// 采用现代化财务管理应用设计风格
/// 包含通知中心、交易提醒、安全通知等功能
class MessageView extends GetView<MessageController> {
  /// 构造函数
  const MessageView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: Column(
          children: [
            // 顶部状态栏
            _buildStatusBar(context),
            SizedBox(height: 24.h),
            // 搜索和筛选区域
            _buildSearchAndFilter(context),
            SizedBox(height: 24.h),
            // 消息分类标签
            _buildMessageCategories(context),
            SizedBox(height: 24.h),
            // 消息列表
            Expanded(
              child: _buildMessageList(context),
            ),
          ],
        ),
      );

  /// 构建状态栏区域
  Widget _buildStatusBar(BuildContext context) => Container(
        padding: EdgeInsets.fromLTRB(20.w, 50.h, 20.w, 20.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).primaryColor,
              Theme.of(context).primaryColor.withValues(alpha: 0.8),
            ],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Notifications',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Stay updated with your finances',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Theme.of(context).textTheme.headlineLarge?.color,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: const Icon(
                    Icons.filter_list,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                SizedBox(width: 12.w),
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: const Icon(
                    Icons.more_vert,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  /// 构建搜索和筛选区域
  Widget _buildSearchAndFilter(BuildContext context) => Container(
        padding: EdgeInsets.all(20.w),
        child: Row(
          children: [
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: TextField(
                  controller: controller.searchController,
                  decoration: InputDecoration(
                    hintText: 'Search notifications...',
                    hintStyle: TextStyle(
                      color: Theme.of(context).textTheme.bodySmall?.color,
                      fontSize: 14.sp,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey[400],
                      size: 20.w,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                  ),
                  onChanged: controller.searchMessages,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Icon(
                Icons.tune,
                color: Colors.grey[600],
                size: 20.w,
              ),
            ),
          ],
        ),
      );

  /// 构建消息分类标签
  Widget _buildMessageCategories(BuildContext context) => Container(
        alignment: Alignment.center,
        height: 36.h,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: [
            _buildCategoryChip('All', true),
            SizedBox(width: 8.w),
            _buildCategoryChip('Transactions', false),
            SizedBox(width: 8.w),
            _buildCategoryChip('Security', false),
            SizedBox(width: 8.w),
            _buildCategoryChip('Promotions', false),
            SizedBox(width: 8.w),
            _buildCategoryChip('System', false),
          ],
        ),
      );

  /// 构建分类标签
  Widget _buildCategoryChip(String label, bool isSelected) => Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color:
              isSelected ? Theme.of(Get.context!).primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected
                ? Theme.of(Get.context!).primaryColor
                : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : Colors.grey[600],
          ),
        ),
      );

  /// 构建消息列表
  Widget _buildMessageList(BuildContext context) => Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.messages.isEmpty) {
          return _buildEmptyState(context);
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          itemCount: controller.messages.length,
          itemBuilder: (context, index) {
            final message = controller.messages[index];
            return _buildMessageCard(context, message);
          },
        );
      });

  /// 构建空状态
  Widget _buildEmptyState(BuildContext context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120.w,
              height: 120.w,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(60.r),
              ),
              child: Icon(
                Icons.notifications_none,
                size: 60.w,
                color: Colors.grey[400],
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'No notifications yet',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              "We'll notify you when something important happens",
              style: TextStyle(
                fontSize: 14.sp,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );

  /// 构建消息卡片
  Widget _buildMessageCard(BuildContext context, Map<String, dynamic> message) {
    final isRead = message['isRead'] as bool;
    final type = message['type'] as String;
    final priority = message['priority'] as String? ?? 'normal';

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () {
            if (!isRead) {
              controller.markAsRead(message['id']);
            }
          },
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 消息图标
                Container(
                  width: 48.w,
                  height: 48.w,
                  decoration: BoxDecoration(
                    color: _getTypeColor(type).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    _getTypeIcon(type),
                    color: _getTypeColor(type),
                    size: 24.w,
                  ),
                ),
                SizedBox(width: 12.w),

                // 消息内容
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              message['title'],
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight:
                                    isRead ? FontWeight.w500 : FontWeight.bold,
                                color: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.color,
                              ),
                            ),
                          ),
                          if (priority == 'high') ...[
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 6.w,
                                vertical: 2.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                'URGENT',
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).cardColor,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                          ],
                          if (!isRead) ...[
                            Container(
                              width: 8.w,
                              height: 8.w,
                              decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        message['content'],
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Text(
                            message['time'],
                            style: TextStyle(
                              fontSize: 12.sp,
                              color:
                                  Theme.of(context).textTheme.bodyMedium?.color,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: _getTypeColor(type).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Text(
                              _getTypeLabel(type),
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w600,
                                color: _getTypeColor(type),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // 操作按钮
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'delete') {
                      controller.deleteMessage(message['id']);
                    } else if (value == 'mark_read' && !isRead) {
                      controller.markAsRead(message['id']);
                    }
                  },
                  itemBuilder: (context) => [
                    if (!isRead)
                      PopupMenuItem(
                        value: 'mark_read',
                        child: Row(
                          children: [
                            Icon(Icons.mark_email_read, size: 16.w),
                            SizedBox(width: 8.w),
                            const Text('Mark as read'),
                          ],
                        ),
                      ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, size: 16.w, color: Colors.red),
                          SizedBox(width: 8.w),
                          const Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ],
                  child: Icon(
                    Icons.more_vert,
                    color: Colors.grey[400],
                    size: 20.w,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 获取消息类型颜色
  Color _getTypeColor(String type) {
    switch (type) {
      case 'transaction':
        return const Color(0xFF4CAF50);
      case 'security':
        return const Color(0xFFF44336);
      case 'promotion':
        return const Color(0xFFFF9800);
      case 'system':
        return const Color(0xFF2196F3);
      case 'investment':
        return const Color(0xFF9C27B0);
      default:
        return Colors.grey;
    }
  }

  /// 获取消息类型图标
  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'transaction':
        return Icons.swap_horiz;
      case 'security':
        return Icons.security;
      case 'promotion':
        return Icons.local_offer;
      case 'system':
        return Icons.notifications;
      case 'investment':
        return Icons.trending_up;
      default:
        return Icons.message;
    }
  }

  /// 获取消息类型标签
  String _getTypeLabel(String type) {
    switch (type) {
      case 'transaction':
        return 'Transaction';
      case 'security':
        return 'Security';
      case 'promotion':
        return 'Promotion';
      case 'system':
        return 'System';
      case 'investment':
        return 'Investment';
      default:
        return 'Message';
    }
  }
}
