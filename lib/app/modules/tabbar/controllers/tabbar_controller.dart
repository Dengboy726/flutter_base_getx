import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/logger.dart';
import '../../home/views/home_view.dart';
import '../../message/views/message_view.dart';
import '../../profile/views/profile_view.dart';

/// * 底部导航控制器类
/// *
/// * 继承自GetxController，负责底部导航栏管理
class TabBarController extends GetxController {
  /// 当前选中的底部导航索引
  final RxInt currentIndex = 0.obs;

  /// 底部导航栏页面列表
  final List<Widget> pages = [
    const HomeView(),
    const MessageView(),
    const ProfileView(),
  ];

  @override
  void onInit() {
    super.onInit();
    _initializePages();
    Logger.logAppState('tabbar_controller_initialized');
  }

  void _initializePages() {
    // 这里会动态加载页面，避免循环依赖
    // 页面将在TabBarView中初始化
  }

  /// 切换底部导航
  void changeBottomNavIndex(int index) {
    if (index == currentIndex.value) {
      return;
    }

    // 直接切换索引，无需动画，性能更好
    currentIndex.value = index;

    Logger.logUserAction(
      'bottom_nav_changed',
      data: {
        'from_index': currentIndex.value,
        'to_index': index,
      },
    );
  }

  /// 直接跳转到指定页面
  void jumpToPage(int index) {
    currentIndex.value = index;

    Logger.logUserAction(
      'page_jumped',
      data: {
        'page_index': index,
      },
    );
  }

  /// 获取当前页面索引
  int get currentPageIndex => currentIndex.value;

  /// 检查是否可以切换页面
  bool canChangePage(int newIndex) => true;

  /// 页面切换前的回调
  void onPageWillChange(int newIndex) {
    Logger.logAppState(
      'page_will_change',
      data: {
        'from': currentIndex.value,
        'to': newIndex,
      },
    );
  }

  /// 页面切换后的回调
  void onPageChanged(int index) {
    Logger.logAppState(
      'page_changed',
      data: {
        'current_index': index,
      },
    );
  }
}
