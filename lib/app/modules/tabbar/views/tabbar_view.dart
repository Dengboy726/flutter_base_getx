import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/tabbar_controller.dart';

/// * 应用主 Tab 页面（底部导航 + IndexedStack）
/// * 使用 GetX 管理状态
class TabbarView extends GetView<TabBarController> {
  /// 构造函数
  const TabbarView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Obx(
          () => IndexedStack(
            index: controller.currentIndex.value,
            children: controller.pages,
          ),
        ),
        bottomNavigationBar: Obx(
          () => BottomNavigationBar(
            currentIndex: controller.currentIndex.value,
            onTap: controller.changeBottomNavIndex,
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined),
                activeIcon: const Icon(Icons.home),
                label: 'bottom_nav_home'.tr,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.message_outlined),
                activeIcon: const Icon(Icons.message),
                label: 'bottom_nav_message'.tr,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.person_outline),
                activeIcon: const Icon(Icons.person),
                label: 'bottom_nav_profile'.tr,
              ),
            ],
          ),
        ),
      );
}
