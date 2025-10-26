import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

/// * 首页控制器类
/// *
/// * 继承自GetxController，负责首页的业务逻辑管理
/// * 包括数据加载、状态管理、用户交互处理等
/// *
/// * 主要功能：
/// * - 首页数据展示
/// * - 底部导航控制
/// * - 内容分类管理
/// * - 用户交互处理
/// * - 数据缓存管理
class HomeController extends GetxController {
  // ==================== 状态管理 ====================

  /// 当前选中的底部导航索引
  /// 用于控制底部导航栏的选中状态
  final RxInt currentIndex = 0.obs;

  // ==================== 页面数据 ====================

  /// 特色内容列表
  /// 展示首页的特色推荐内容
  final RxList<Map<String, dynamic>> featuredItems =
      <Map<String, dynamic>>[].obs;

  /// 分类数据列表
  /// 展示应用的功能分类
  final RxList<Map<String, dynamic>> categories = <Map<String, dynamic>>[].obs;

  /// 最近项目列表
  /// 展示用户最近访问或操作的项目
  final RxList<Map<String, dynamic>> recentItems = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  void _loadData() {
    // 模拟加载财务管理数据
    featuredItems.value = [
      {
        'id': 1,
        'title': 'Investment Portfolio',
        'subtitle': 'Track your investments',
        'image': 'https://picsum.photos/300/200?random=1',
        'rating': 4.8,
      },
      {
        'id': 2,
        'title': 'Savings Goals',
        'subtitle': 'Achieve your financial goals',
        'image': 'https://picsum.photos/300/200?random=2',
        'rating': 4.6,
      },
      {
        'id': 3,
        'title': 'Budget Planning',
        'subtitle': 'Plan your monthly budget',
        'image': 'https://picsum.photos/300/200?random=3',
        'rating': 4.9,
      },
    ];

    categories.value = [
      {
        'id': 1,
        'name': 'Transfer',
        'icon': '🔄',
        'color': 0xFF4CAF50,
      },
      {
        'id': 2,
        'name': 'Pay Bills',
        'icon': '📄',
        'color': 0xFF2196F3,
      },
      {
        'id': 3,
        'name': 'Invest',
        'icon': '📈',
        'color': 0xFFFF9800,
      },
      {
        'id': 4,
        'name': 'More',
        'icon': '⋯',
        'color': 0xFF9C27B0,
      },
    ];

    recentItems.value = [
      {
        'id': 1,
        'title': 'Salary Deposit',
        'subtitle': 'Monthly salary from company',
        'amount': r'+$5,000.00',
        'type': 'income',
        'time': '2 hours ago',
      },
      {
        'id': 2,
        'title': 'Grocery Shopping',
        'subtitle': 'Supermarket purchase',
        'amount': r'-$85.50',
        'type': 'expense',
        'time': '1 day ago',
      },
      {
        'id': 3,
        'title': 'Electricity Bill',
        'subtitle': 'Monthly utility payment',
        'amount': r'-$120.00',
        'type': 'expense',
        'time': '2 days ago',
      },
      {
        'id': 4,
        'title': 'Investment Return',
        'subtitle': 'Stock market gains',
        'amount': r'+$250.00',
        'type': 'income',
        'time': '3 days ago',
      },
      {
        'id': 5,
        'title': 'Transfer to Savings',
        'subtitle': 'Monthly savings transfer',
        'amount': r'-$500.00',
        'type': 'transfer',
        'time': '1 week ago',
      },
    ];
  }

  /// 切换底部导航索引
  void changeBottomNavIndex(int index) {
    currentIndex.value = index;

    // 根据索引跳转到对应页面
    switch (index) {
      case 0:
        // 首页
        break;
      case 1:
        Get.toNamed(
          AppRoutes.profile,
        );
        break;
    }
  }

  /// 处理特色项目点击事件
  void onFeaturedItemTap(Map<String, dynamic> item) {
    Get.snackbar(
      'info'.tr,
      '${'viewing'.tr}: ${item['title']}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// 处理分类点击事件
  void onCategoryTap(Map<String, dynamic> category) {
    Get.snackbar(
      'info'.tr,
      '${'browsing'.tr}: ${category['name']}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// 处理最近项目点击事件
  void onRecentItemTap(Map<String, dynamic> item) {
    Get.snackbar(
      'info'.tr,
      '${'viewing'.tr}: ${item['title']}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// 刷新数据
  void refreshData() {
    _loadData();
    Get.snackbar(
      'success'.tr,
      'data_refreshed'.tr,
      snackPosition: SnackPosition.TOP,
    );
  }
}
